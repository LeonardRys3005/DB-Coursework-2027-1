# Partial 3 — implementation and observed results

The two proposals from [Partial 2](propuestas-p2.md) are unchanged. The source snapshot used for the improvements is [8971c9b5daad3e6edc8174ba326b36bbc73e3a08](https://github.com/adamighti2/Data_Warehouse_IJCOPI/tree/8971c9b5daad3e6edc8174ba326b36bbc73e3a08). The new source is included in the portfolio candidate; once published the portfolio commit will identify its exact bytes. No changes to the upstream repository or issues are claimed.

## 1. Historical input recovery

[Implementation](../../../codigo/parcial-3/agua/recuperar_historico.py) and [controlled tests](../../../codigo/parcial-3/pruebas/recuperacion-fixtures.txt). Run `python recuperar_historico.py --repo PATH_TO_PINNED_CHECKOUT --destino SEPARATE_STAGING --solo B5` with the required pinned metadata and three B5 parts available. The selected mode verifies metadata, parts, bytes, MD5 and SHA-256; rejects conflicting destination files and does not change upstream manifests. Full mode delegates to the upstream corpus restorer; this was not run.

| B5 DENUE | Bytes | Outcome |
| --- | ---: | --- |
| Expected original | 45,439,249 | Manifest |
| Earlier external download | 48,157,585 | Rejected, historical evidence in P2 |
| Recovered on 15 December 2026 | 45,439,249 | Verified SHA-256 and MD5 |

[Actual recovery JSON](../pruebas/parcial-3/recuperacion-b5.json): SHA-256 `ae608f30118f6313e9d537ea22918b2c9e9a3d3f19c2ddf5907f55dbb1642b19`, MD5 `e78bf537a5fb6d89d864ffa03b933ec1`. The historical external failure was not newly reproduced. The real B5 recovery ran successfully; the capture was omitted because the terminal was not foreground. The subsequent [local verification screenshot](../img/parcial-3/01-recuperacion-b5.png) shows `Get-FileHash` returning the expected SHA-256 and the file length of 45,439,249 bytes. This verifies the recovered file without repeating the download. This is not a full corpus restore, a new full ETL, or integrated replacement of the original downloader; it is an auxiliary entry point that prepares historical inputs.

## 2. Deficit-alert evaluation

[Implementation](../../../codigo/parcial-3/agua/evaluacion_alertas.py), [synthetic measurements](../../../codigo/parcial-3/agua/fixtures/mediciones-sinteticas.csv), [synthetic incident labels](../../../codigo/parcial-3/agua/fixtures/incidentes-sinteticos.csv), [controlled tests](../../../codigo/parcial-3/pruebas/alertas-fixtures.txt). Run `python evaluacion_alertas.py fixtures/mediciones-sinteticas.csv fixtures/incidentes-sinteticos.csv --budget 6` inside the `agua` directory. The auxiliary in-memory SQLite model separates measurements from labels with source and quality metadata. It distinguishes zero observed, deficit, excess and no usable measurement. The baseline uses the absolute standardized billing formula on the synthetic territory-period units (not an exact rerun of the original 2019 aggregated benchmark). The alternative ranks relative physical deficit. The comparison uses the same eligible units and equal budget. No warehouse schema changes were made.

| Metric | Baseline | Deficit score |
| --- | ---: | ---: |
| Alerts | 6 | 6 |
| True positives | 2 | 3 |
| Precision | 0.3333 | 0.5000 |
| Recall | 0.6667 | 1.0000 |
| Average precision | 0.3714 | 1.0000 |

[Actual run JSON](../pruebas/parcial-3/alertas-resultado.json) and [terminal capture](../img/parcial-3/02-alertas.png). 40 test rows, 34 eligible, three positive labels, 72% measurement coverage, 92.5% label coverage. Descriptive cluster-resampling intervals are in the JSON. The fixture is designed and simulated, not independent empirical evidence. Real measurement and verified incident labels have not been obtained. Scientific validation and integration with the updated PostgreSQL warehouse are **incomplete**. These results do not establish real-world alert performance.
