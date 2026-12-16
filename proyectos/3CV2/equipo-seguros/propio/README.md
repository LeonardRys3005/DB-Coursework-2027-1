# Original project · SegurosAuto ESCOM

## Run and verify

- **Tested environment.** PostgreSQL 16 (Docker container `postgres-practica4-5`), Python 3.11 + FastAPI + Uvicorn + `psycopg` v3 (Docker container `api-seguros-escom` on port `8000`), Alpine.js frontend (`index.html`), and Cloudflare Tunnel (`cloudflared`) for public HTTPS exposure.
- **Setup.** From the [source repository](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO):
  1. Copy `.env.example` to `.env` with local test credentials (never commit `.env`).
  2. Start the database, REST API, and public tunnel with Docker Compose:
```bash
docker compose up -d --build