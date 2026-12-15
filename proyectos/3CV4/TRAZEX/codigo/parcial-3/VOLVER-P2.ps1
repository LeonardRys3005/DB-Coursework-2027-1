# Restore routing to prior P2 guard without touching DB data.
$ErrorActionPreference='Stop'
$net='p2demo-8f20430387-net';$old='p2demo-8f20430387-guard'
$oldState=& docker inspect --format '{{.State.Running}}' $old
if($LASTEXITCODE -ne 0 -or $oldState -ne 'true'){throw 'Original P2 guard is not running. No changes.'}
& docker rm -f p3-trazex-guard 2>$null|Out-Null
& docker rm -f p3-trazex-web 2>$null|Out-Null
$j=(& docker inspect --format '{{json .NetworkSettings.Networks}}' $old)|ConvertFrom-Json
if($j.PSObject.Properties.Name -notcontains $net){& docker network connect --alias guard $net $old;if($LASTEXITCODE -ne 0){throw 'Reconnection failed'}}
Write-Host 'P2 guard restored. The two read-only P3 views and any P3 test record remain; no tables or volumes deleted.'
