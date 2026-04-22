# canvas-postgres

Minimal Postgres 15 container for deploying on Klutch as the database for Canvas LMS.

## Deploy on Klutch

1. Push this repo to GitHub (e.g. `FloridaGames/canvas-postgres`).
2. Klutch project → **+ NEW APP** → connect this repo → Deploy.
3. **Environment variables** (set in Klutch app settings):
   - `POSTGRES_PASSWORD` = *(generate a strong one, save it!)*
   - `POSTGRES_USER` = `canvas` (already in Dockerfile, can override)
   - `POSTGRES_DB` = `canvas_production` (already in Dockerfile)
4. **Networking**: internal port `5432`. Do NOT expose publicly.
5. **Volume**: attach a persistent volume (≥20 GB) mounted at `/var/lib/postgresql/data`.
6. Deploy. Once healthy, copy the internal hostname Klutch assigns (e.g. `canvas-postgres.internal`).

Your Canvas app's `DATABASE_URL` env var will then be:
```
postgresql://canvas:<POSTGRES_PASSWORD>@canvas-postgres.internal:5432/canvas_production
```
