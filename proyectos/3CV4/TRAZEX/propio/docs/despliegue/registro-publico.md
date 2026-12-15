# Public registration verification — 15 December 2026

Public address: [TRAZEX](https://quadrant-truck-unbiased.ngrok-free.dev/). Open the exact URL, without tracking parameters. The demonstration runs on the student's Windows laptop; it is reachable only while the laptop, Docker and ngrok remain running. Free ngrok visitors may see a warning and must select Visit Site. It is not permanent hosting.

The mobile browser displayed the form and confirmed ID 9 with RFC `DEM26121454C`. The same row was subsequently recovered using the following read-only command in the isolated demonstration database:

```cmd
docker exec p2demo-8f20430387-db psql -U postgres -d trazex -c "SELECT id_cliente, rfc, razon_social, correo FROM trazex.cliente WHERE rfc = 'DEM26121454C';"
```

Observed in the terminal screenshot (transcription):

| id_cliente | rfc | razon_social | correo |
| --- | --- | --- | --- |
| 9 | DEM26121454C | Cliente prueba P2 | p2@example.invalid |

The output reports `(1 row)`. The original screenshot includes two earlier unsuccessful administrator-login attempts. Neither wrote data. The successful query used `postgres`; the API uses the separate restricted `trazex_app` role. No credentials are included.

- [Mobile entry](../img/parcial-2/01-app-publica.jpg) and [successful mobile registration](../img/parcial-2/02-registro-publico.jpg).
- [Direct SELECT](../img/parcial-2/04-select-registro.png), [ngrok session](../img/parcial-2/05-ngrok-activo.png), and [V3 origin HTTP 200](../img/parcial-2/06-origen-v3.png).
- [Backend connection report](../img/parcial-2/03-backend-sgbd.png) and [raw output](../pruebas/parcial-2/backend-sgbd.txt) are from the earlier isolated run on 14 December, not from the exact ngrok session. The current session's successful registration and matching SELECT establish end-to-end persistence independently.
- [Architecture](../arquitectura/parcial-2.svg); [gateway source](demo_guard.py). The gateway allows only the predefined fictional tuple, not arbitrary client registration. A repeated insertion of the same RFC is expected to be rejected by uniqueness. The URL can be reviewed, but it is not a general-purpose production deployment.

The original source revision was pinned by the assistant to `61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5`. The P1 integrity reinforcement was included in the V3 startup script. The 14 December execution log covers the seven sequential regression cases; no independent new concurrency test is claimed. The Cloudflare attempt failed; the successful external demonstration used ngrok instead. No secret or public database port is needed. The earlier execution status files retain the failed Cloudflare outcome as historical provenance.
