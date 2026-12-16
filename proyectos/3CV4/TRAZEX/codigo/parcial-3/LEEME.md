# P3-L01 — Implementation and local verification candidate

No GitHub publication in this lot. The existing portfolio P1/P2 remains at `dfd698276a36bae0ca0b0eefa4b0a1ab3fab1983`. Sources: TRAZEX `61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5`, Agua `8971c9b5daad3e6edc8174ba326b36bbc73e3a08`. Candidate files are intended for the final portfolio or linked source revisions after explicit approval.

## Execute on the existing Windows demonstration

Extract the entire ZIP to a separate directory, open CMD in it and run `CERRAR-P3.cmd`. Keep Docker Desktop and the previously authenticated ngrok process running. The script expects the exact existing isolated P2 containers, network and the already verified P2 test record. It does not download a Docker image, rebuild the warehouse or access the original database. It does retrieve the pinned B5 corpus parts (45,439,249 bytes of scientific input) with Git sparse checkout. It runs independent blocks: an alert test using synthetic fixtures, B5 recovery, PostgreSQL and HTTP checks. A failed Agua block does not prevent attempting TRAZEX.

The two new views expose only an expedition progress report and its requirements; no base tables or columns change. The application and gateway run in two new containers on the existing demo network. After local tests, the script disconnects the prior gateway from that network and connects the new gateway with the same `guard` alias, preserving the same ngrok session. The prior web and gateway containers remain available. If verification fails before the registration is confirmed, the script attempts rollback; `VOLVER-P2.cmd` is an explicit routing-only recovery option (new views and any already saved P3 test record remain). Do not run the script twice if it already created the P3 environment. This PowerShell automation has been statically reviewed, not executed on Windows. Real PostgreSQL tests have not yet run in this candidate.

When the green URL appears, use mobile data and open the existing URL. Take five distinct screenshots: public entry; successful new test registration (click **Cargar datos de prueba**, then **Guardar cliente**); list of clients; documentary report/expeditions; duplicate RFC rejection (press Save again). Return to CMD, press Enter and send the resulting `P3-evidencias-*.zip` and the five mobile screenshots. If the public page fails, press S and send the ZIP rather than repeating. No secrets or real data should be visible. The assistant attempts actual terminal captures of the two Agua results; if they cannot be captured, logs are retained and screenshots remain pending. No output generated here is represented as a screenshot of the user's machine.

## Improvements to Agua

### 1. Historical recovery

`agua/recuperar_historico.py` provides a historical input-recovery entry point. Default mode delegates the whole corpus restoration to the existing upstream verifier. `--solo B5` restores only the selected pinned input into an external staging directory, checks file sizes and SHA-256/MD5 against the two original metadata sources, verifies each stored part, refuses conflicting output and checks available disk space. It does not alter the source data, manifests, ETL or active warehouse. The selected mode is independently implemented; it does not claim to have run the upstream full-corpus verifier. The assistant checks Git HEAD and the code checks the Git blob identifiers of pinned metadata. In the Docker image without Git, the code checks the exact pinned metadata bytes rather than Git HEAD; the Windows script verifies HEAD externally.

Run (from Python with the pinned source checkout available):

```
python agua/recuperar_historico.py --repo PATH_TO_PINNED_CHECKOUT --destino SEPARATE_STAGING --solo B5
```

Actual historical B5 expected size is 45,439,249 bytes; SHA-256 `ae608f30118f6313e9d537ea22918b2c9e9a3d3f19c2ddf5907f55dbb1642b19`. The previous 48,157,585-byte mismatch is documented in the published P2 proposal. Six controlled tests pass (unavailable source, changed source, corrupt part, repeat, no overwrite, external staging). A real recovery of B5 is still pending on Windows. Full restoration of 65 logical inputs and end-to-end ETL reconstruction/export validation are not established. This wrapper prepares inputs; it does not automatically execute ETL.

### 2. Deficit-alert evaluation

`agua/evaluacion_alertas.py` creates an auxiliary SQLite in-memory evaluation database with separate measurement and independently labelled incident tables; does not change the original PostgreSQL warehouse. It distinguishes zero measured from missing measurements and estimated billing, validates source identifiers, quality, coverage and known/unknown incident labels, and checks that adjustment and test sets do not overlap territorially or temporally. Its baseline uses the published absolute standardized billing-score formula per borough and period; the alternative ranks relative physical deficit from an externally supplied reference and observed measurement. Both are compared on the same eligible labelled units and same alert budget; AP uses grouped score thresholds. It includes descriptive territorial cluster resampling intervals. The fixed reference is supplied, not trained on the adjustment set. The code does not certify that distinct source names are genuinely independent or that a supplied reference is valid.

```
python agua/evaluacion_alertas.py agua/fixtures/mediciones-sinteticas.csv agua/fixtures/incidentes-sinteticos.csv --budget 6
```

Eight controlled tests passed. The reproducible synthetic fixture includes 40 test rows, of which 34 are comparable (3 positives). With six alerts, precision 2/6 versus 3/6, recall 2/3 versus 3/3, AP 0.3714 versus 1.0. These are designed synthetic examples with label-related simulated measurements, **not evidence of better real-world detection**. An official CDMX citizen-report dataset exists (https://www.datos.cdmx.gob.mx/dataset/reportes-de-agua); citizen reports do not by themselves establish confirmed incidents, negative labels, complete coverage or matched metering denominators. No real independent incident labels or physical measurement data have been obtained. The originally proposed scientific validation and full warehouse integration remain incomplete. The evaluated implementation is an auxiliary technical prototype, not the full original proposal.

## TRAZEX candidate

`trazex/app.py`, `index.html`, `demo_guard.py`, `06_consultas_demo.sql`, `pruebas_p3.sql`, `prueba_http_real.py` and `consultas_p3.sql`. The new UI includes client registration, persisted clients, expedition progress, documentary requirements and duplicate validation. The server uses parameterized SQL and the existing restricted application role; public gateway and backend allow only one P3 fictional registration and defined read routes. Tracking parameters on GET paths are stripped, arbitrary paths are rejected. The two new views use existing tables and views; the 17-table model remains unchanged by the proposed migration. Seven HTTP tests passed with a fake DB driver and the actual API and gateway. Python and JavaScript syntax checked. Browser automation was blocked by the environment; no browser execution or real database result is claimed for the candidate. `consultas_p3.sql` prepares 27 read-only queries across the ten SQL categories from the integrated practice. They need a real PostgreSQL run; no claim to cover every requirement of the integrated 9–12 practices (calculus/RelaX, second DBMS, transaction exercise, indexing benchmark, questionnaire, triggers/procedures, CI, individual exercises and other assigned-warehouse tasks remain to assess). Do not replace historical practices with new work claimed as historical.

## Reproduction and review

Run `python test_recuperacion.py` and `python test_alertas.py` inside `agua/`; `python test_http.py` inside `trazex/`. These tests require only Python standard library because the HTTP test uses a fake psycopg driver. The deployed server requires the original image with psycopg 3.2.9. `pruebas/` contains actual outputs of the local controlled tests. The manifest lists file bytes and SHA-256. ChatGPT (OpenAI) was used during development and documentation. No new commits, issues or PR have been published.
