# P3 candidate local verification. Does not push to GitHub. No downloads of Docker images.
$ErrorActionPreference='Stop'
$ProgressPreference='SilentlyContinue'
[Console]::OutputEncoding=[Text.UTF8Encoding]::new($false)
$OutputEncoding=[Console]::OutputEncoding
$here=Split-Path -Parent $MyInvocation.MyCommand.Path
$stamp=Get-Date -Format 'yyyyMMdd-HHmmss'
$work=Join-Path $here "trabajo-p3-$stamp"
$out=Join-Path $work 'evidencias'
New-Item -ItemType Directory -Force -Path $out|Out-Null
$log=Join-Path $out 'estado.txt'
$db='p2demo-8f20430387-db';$web='p2demo-8f20430387-web';$old='p2demo-8f20430387-guard';$net='p2demo-8f20430387-net'
$newweb='p3-trazex-web';$newguard='p3-trazex-guard';$ngrok='p2-ngrok'
$url='https://quadrant-truck-unbiased.ngrok-free.dev/'
$script:views=$false;$script:oldDetached=$false;$script:newAttached=$false;$script:webCreated=$false;$script:guardCreated=$false;$script:switched=$false;$script:registrationVerified=$false
function Note([string]$s){Write-Host $s;Add-Content -LiteralPath $log -Value $s -Encoding UTF8}
function Run([string]$exe,[string[]]$a){$oldE=$ErrorActionPreference;$ErrorActionPreference='Continue';try{& $exe @a;if($LASTEXITCODE -ne 0){throw "$exe failed, exit $LASTEXITCODE"}}finally{$ErrorActionPreference=$oldE}}
function ReadNative([string]$exe,[string[]]$a){$oldE=$ErrorActionPreference;$ErrorActionPreference='Continue';try{$v=@(& $exe @a 2>$null);if($LASTEXITCODE -ne 0){throw "$exe failed, exit $LASTEXITCODE"};return ($v -join "`n")}finally{$ErrorActionPreference=$oldE}}
function SaveText([string]$p,[string]$s){[IO.File]::WriteAllText($p,$s,[Text.UTF8Encoding]::new($false))}
function PgFile([string]$file,[string]$report){
 Run docker @('cp',$file,"${db}:/tmp/p3-ejecutar.sql")
 $oldE=$ErrorActionPreference;$ErrorActionPreference='Continue'
 try{$v=@(& docker exec $db psql -X -U postgres -d trazex -v ON_ERROR_STOP=1 -P pager=off -f /tmp/p3-ejecutar.sql 2>&1);$rc=$LASTEXITCODE;SaveText $report ($v -join "`n");$v|ForEach-Object {Write-Host $_};if($rc -ne 0){throw "PostgreSQL failed ($rc)"}}finally{$ErrorActionPreference=$oldE}
}
function OnNet([string]$name){$j=ReadNative docker @('inspect','--format','{{json .NetworkSettings.Networks}}',$name)|ConvertFrom-Json;return ($j.PSObject.Properties.Name -contains $net)}
function RollbackDemo(){
 if($script:guardCreated){& docker rm -f $newguard 2>$null|Out-Null}
 if($script:oldDetached){if(!(OnNet $old)){Run docker @('network','connect','--alias','guard',$net,$old)}}
 if($script:webCreated){& docker rm -f $newweb 2>$null|Out-Null}
 if($script:views){try{Run docker @('exec',$db,'psql','-X','-U','postgres','-d','trazex','-v','ON_ERROR_STOP=1','-c','DROP VIEW trazex.v_demo_requisitos, trazex.v_demo_expedientes;')}catch{Note 'New views could not be rolled back. No table data changed by migration.'}}
 Note 'Rollback requested: original P2 guard and web retained. Check current availability if network restoration failed.'
}
# Real foreground captures of the displayed command output, only from this terminal.
Add-Type -AssemblyName System.Drawing
Add-Type @'
using System; using System.Runtime.InteropServices; using System.Text;
public static class P3Window {
 [StructLayout(LayoutKind.Sequential)] public struct RECT { public int Left, Top, Right, Bottom; }
 [DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
 [DllImport("user32.dll",CharSet=CharSet.Unicode)] public static extern int GetWindowText(IntPtr h,StringBuilder b,int n);
 [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h,out RECT r);
 [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
}
'@
[P3Window]::SetProcessDPIAware()|Out-Null
function Capture([string]$name){
 # Do not capture arbitrary other windows or prior secret entry.
 try{$h=[P3Window]::GetForegroundWindow();$b=New-Object Text.StringBuilder 512;[P3Window]::GetWindowText($h,$b,512)|Out-Null
 if($b.ToString() -notmatch '(?i)P3|powershell|terminal|cmd|s[ií]mbolo del sistema'){Note "Capture omitted ($name): terminal not foreground";return}
 $r=New-Object P3Window+RECT;if(![P3Window]::GetWindowRect($h,[ref]$r)){return};$w=$r.Right-$r.Left;$ht=$r.Bottom-$r.Top;if($w -le 0 -or $ht -le 0){return}
 $bmp=New-Object Drawing.Bitmap($w,$ht);$g=[Drawing.Graphics]::FromImage($bmp);try{$g.CopyFromScreen($r.Left,$r.Top,0,0,$bmp.Size);$bmp.Save((Join-Path $out $name),[Drawing.Imaging.ImageFormat]::Png)}finally{$g.Dispose();$bmp.Dispose()};Note "Captured real terminal: $name"}catch{Note "Capture unavailable: $name"}
}
try{$Host.UI.RawUI.WindowTitle='TRAZEX P3 - verificacion'}catch{}
Note "Execution: $((Get-Date).ToString('o'))"
Note 'Only isolated P2 demo may be updated; no original database, volumes or ngrok token accessed for publication. No Git push.'
try{
 Get-Command docker -ErrorAction Stop|Out-Null
 foreach($n in @($db,$web,$old,$ngrok)){if((ReadNative docker @('inspect','--format','{{.State.Running}}',$n)).Trim() -ne 'true'){throw "Required container is not running: $n"}}
 if(!(OnNet $old) -or !(OnNet $web) -or !(OnNet $db) -or !(OnNet $ngrok)){throw 'Unexpected demo network'}
 $image=(ReadNative docker @('inspect','--format','{{.Image}}',$web)).Trim()
 Note 'Existing P2 isolated environment found. Reusing its local image.'
 # Agua: run the technical fixture using Python from cached image, no network.
 try{
  Clear-Host;Write-Host 'AGUA MEJORA 2 - PRUEBA TECNICA CON DATOS SINTETICOS' -ForegroundColor Cyan
  $a=ReadNative docker @('run','--rm','--pull','never','--network','none','-v',"$(Join-Path $here 'agua'):/tools:ro",$image,'python','/tools/evaluacion_alertas.py','/tools/fixtures/mediciones-sinteticas.csv','/tools/fixtures/incidentes-sinteticos.csv','--budget','6')
  SaveText (Join-Path $out 'alertas-resultado.json') $a;$j=$a|ConvertFrom-Json
  Write-Host "Test rows: $($j.test_rows) | Comparable: $($j.eligible_rows) | Alert budget: $($j.budget)"
  Write-Host "Before precision=$($j.before.precision) recall=$($j.before.recall) AP=$($j.before.ap)"
  Write-Host "After  precision=$($j.after.precision) recall=$($j.after.recall) AP=$($j.after.ap)"
  Write-Host "Measured coverage=$($j.meter_coverage) | Label coverage=$($j.label_coverage)"
  Write-Host 'SIMULATED DATA. No scientific validation of real incidents.' -ForegroundColor Yellow
  Capture 'agua-mejora-02-alertas.png';Note 'Alert evaluation executed on synthetic inputs; no real independent labels.'
 }catch{Note "Alert technical run failed: $($_.Exception.Message)"}
 # Real B5 recovery (sparse checkout of the exact 45 MB source; not the full corpus).
 try{
  Get-Command git -ErrorAction Stop|Out-Null
  $repo=Join-Path $work 'agua-pinned';$sha='8971c9b5daad3e6edc8174ba326b36bbc73e3a08'
  $env:GIT_TERMINAL_PROMPT='0'
  Run git @('init','-q',$repo);Run git @('-C',$repo,'config','core.autocrlf','false');Run git @('-C',$repo,'remote','add','origin','https://github.com/adamighti2/Data_Warehouse_IJCOPI.git');Run git @('-C',$repo,'config','remote.origin.promisor','true');Run git @('-C',$repo,'config','remote.origin.partialclonefilter','blob:none');Run git @('-C',$repo,'config','http.lowSpeedLimit','1024');Run git @('-C',$repo,'config','http.lowSpeedTime','35')
  Run git @('-C',$repo,'fetch','--no-tags','--depth=1','--filter=blob:none','origin',$sha)
  Run git @('-C',$repo,'sparse-checkout','set','--no-cone','/corpus/catalogo.json','/warehouse_ampliado/fuentes.json','/corpus/originales/B5/')
  Run git @('-C',$repo,'checkout','--detach','FETCH_HEAD')
  if((ReadNative git @('-C',$repo,'rev-parse','HEAD')).Trim() -ne $sha){throw 'Wrong corpus revision'}
  $dest=Join-Path $work 'restaurado';New-Item -ItemType Directory -Force -Path $dest|Out-Null
  Clear-Host;Write-Host 'AGUA MEJORA 1 - RECUPERACION B5 REAL DEL CORPUS PRESERVADO' -ForegroundColor Cyan
  $r=ReadNative docker @('run','--rm','--pull','never','--network','none','-v',"${repo}:/input:ro",'-v',"$(Join-Path $here 'agua'):/tools:ro",'-v',"${dest}:/restaurado",$image,'python','/tools/recuperar_historico.py','--repo','/input','--destino','/restaurado','--solo','B5')
  SaveText (Join-Path $out 'recuperacion-b5.json') $r;Write-Host $r
  Capture 'agua-mejora-01-recuperacion.png';Note 'B5 real bytes restored and verified; no full warehouse reconstruction.'
 }catch{Note "Real B5 recovery not verified: $($_.Exception.Message)"}finally{Remove-Item Env:GIT_TERMINAL_PROMPT -ErrorAction SilentlyContinue}
 # Verify safe demo state before making changes.
 $pre=(ReadNative docker @('exec',$db,'psql','-X','-U','postgres','-d','trazex','-At','-v','ON_ERROR_STOP=1','-c',"SELECT (SELECT count(*) FROM information_schema.tables WHERE table_schema='trazex' AND table_type='BASE TABLE')=17 AND (SELECT count(*) FROM trazex.cliente WHERE rfc NOT LIKE 'DEM%' OR correo IS NULL OR correo NOT LIKE '%.invalid')=0 AND EXISTS (SELECT 1 FROM trazex.cliente WHERE id_cliente=9 AND rfc='DEM26121454C') AND NOT EXISTS (SELECT 1 FROM trazex.cliente WHERE rfc='DEM261215P3A') AND NOT EXISTS (SELECT 1 FROM trazex.operacion WHERE folio NOT LIKE 'TRX-DEMO-%') AND to_regclass('trazex.v_demo_expedientes') IS NULL AND to_regclass('trazex.v_demo_requisitos') IS NULL;" )).Trim()
 if($pre -ne 't'){throw 'Demo precondition failed; no changes applied.'}
 $names=(ReadNative docker @('ps','-a','--format','{{.Names}}')) -split "`n"
 if(($names -contains $newweb) -or ($names -contains $newguard)){throw 'P3 candidate container already exists; do not repeat automatically.'}
 Note 'Applying two read-only views to the isolated demo. Original P2 tables and records retained.'
 PgFile (Join-Path $here 'trazex/06_consultas_demo.sql') (Join-Path $out 'migracion-06.txt');$script:views=$true
 PgFile (Join-Path $here 'trazex/pruebas_p3.sql') (Join-Path $out 'pruebas-pg-p3.txt')
 # Copy credentials only inside process memory; never print or archive them.
 $originalEnv=(ReadNative docker @('inspect','--format','{{json .Config.Env}}',$web))|ConvertFrom-Json
 $values=@{};foreach($entry in $originalEnv){$p=$entry.IndexOf('=');if($p -gt 0){$values[$entry.Substring(0,$p)]=$entry.Substring($p+1)}}
 if($values['DB_HOST'] -ne 'db' -or $values['DB_NAME'] -ne 'trazex' -or $values['DB_USER'] -ne 'trazex_app' -or !$values['DB_PASSWORD']){throw 'Unexpected web database configuration'}
 $env:DB_PASSWORD=$values['DB_PASSWORD'];$values.Clear();$originalEnv=$null
 try{Run docker @('run','--rm','--pull','never','-d','--name',$newweb,'--network',$net,'--network-alias','web-p3','--cap-drop','ALL','--security-opt','no-new-privileges','-e','DB_HOST=db','-e','DB_NAME=trazex','-e','DB_USER=trazex_app','-e','DB_PASSWORD','-v',"$(Join-Path $here 'trazex'):/p3:ro",$image,'python','/p3/app.py');$script:webCreated=$true}finally{Remove-Item Env:DB_PASSWORD -ErrorAction SilentlyContinue}
 Run docker @('run','--rm','--pull','never','-d','--name',$newguard,'--network',$net,'--network-alias','guard-p3','--cap-drop','ALL','--security-opt','no-new-privileges','-e','P3_UPSTREAM=web-p3','-v',"$(Join-Path $here 'trazex'):/p3:ro",$image,'python','/p3/demo_guard.py');$script:guardCreated=$true
 $ok=$false;for($i=0;$i -lt 8;$i++){try{$result=ReadNative docker @('exec',$newweb,'python','/p3/prueba_http_real.py','http://guard-p3:8081');$ok=$true;break}catch{Start-Sleep -Seconds 2}};if(!$ok){throw 'P3 isolated API smoke test failed'}
 SaveText (Join-Path $out 'http-antes-intercambio.txt') $result;Note $result
 # Swap ONLY the guard alias, keeping P2 containers alive and the existing ngrok session.
 Run docker @('network','disconnect',$net,$old);$script:oldDetached=$true
 Run docker @('network','disconnect',$net,$newguard)
 Run docker @('network','connect','--alias','guard','--alias','guard-p3',$net,$newguard);$script:newAttached=$true
 $ok=$false;for($i=0;$i -lt 5;$i++){try{$result=ReadNative docker @('exec',$newweb,'python','/p3/prueba_http_real.py','http://guard:8081');$ok=$true;break}catch{Start-Sleep -Seconds 2}};if(!$ok){throw 'New guard did not respond through original alias'}
 SaveText (Join-Path $out 'http-despues-intercambio.txt') $result;Note $result
 try{$public=Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 15 -Headers @{'ngrok-skip-browser-warning'='1'};if($public.StatusCode -eq 200 -and $public.Content.Contains('Control documental')){Note 'Public P3 HTML returned HTTP 200 from Windows.'}else{Note 'Windows public HTTP response unexpected; use mobile to verify.'}}catch{Note 'Windows public verification unavailable; use mobile to verify.'}
 $script:switched=$true
 Write-Host "`nURL PUBLICA (misma de P2): $url" -ForegroundColor Green
 Write-Host 'CELULAR: datos moviles, abrir URL; 1 captura al entrar; pulsa Cargar datos de prueba y Guardar; 2 captura del exito; 3 Clientes; 4 Control documental o Expedientes; vuelve a guardar los mismos datos; 5 captura del RFC duplicado.' -ForegroundColor Cyan
 Write-Host 'Envia esas cinco capturas al chat junto con el ZIP. No escribas datos personales. Si falla el acceso, pulsa S para restaurar la ruta P2.'
 if((Read-Host 'ENTER despues de registrar desde Internet, S si no funciona') -match '^[sS]$'){throw 'External P3 test not confirmed by student'}
 $sel=ReadNative docker @('exec',$db,'psql','-X','-U','postgres','-d','trazex','--csv','-v','ON_ERROR_STOP=1','-c',"SELECT id_cliente,rfc,razon_social,correo FROM trazex.cliente WHERE rfc='DEM261215P3A';")
 SaveText (Join-Path $out 'select-registro-p3.csv') $sel;$records=@($sel|ConvertFrom-Csv)
 if($records.Count -ne 1 -or $records[0].rfc -ne 'DEM261215P3A' -or $records[0].razon_social -ne 'Cliente prueba P3' -or $records[0].correo -ne 'p3@example.invalid'){throw 'New record not verified in PostgreSQL'}
 $script:registrationVerified=$true
 Note "P3 registration verified by SELECT: ID $($records[0].id_cliente), RFC DEM261215P3A. Mobile origin requires screenshots."
 PgFile (Join-Path $here 'trazex/consultas_p3.sql') (Join-Path $out 'consultas-p3-postgres.txt')
 Note '27 read-only SQL queries executed (if no SQL error above). Not the whole integrated Practice 9-12.'
 Note 'P3 remains online using original ngrok tunnel; keep laptop, Docker and ngrok running.'
}catch{
 Note "P3 local verification incomplete: $($_.Exception.Message)"
 if(!$script:registrationVerified -and ($script:webCreated -or $script:guardCreated -or $script:oldDetached -or $script:views)){try{RollbackDemo}catch{Note 'Rollback was incomplete; preserve all containers and send diagnosis.'}}
}finally{
 Remove-Item Env:DB_PASSWORD -ErrorAction SilentlyContinue
 $zip=Join-Path $here "P3-evidencias-$stamp.zip";Compress-Archive -Path (Join-Path $out '*') -DestinationPath $zip -Force
 Write-Host "`nENVIA AL CHAT: $zip" -ForegroundColor Green
 Write-Host 'Revisa las capturas para excluir datos personales. No se hizo push a GitHub.'
}
