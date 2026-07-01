# AiValytics Scratch

Fresh React + Python + Supabase rebuild for AiValytics.

This project starts with the admin CMS side first:

- taxonomy management
- tests management
- coding problem management
- admin overview metrics

The same live Supabase project is reused as the backend data source.

## Structure

- `frontend/`
  React + Vite admin panel
- `backend/`
  FastAPI admin CMS API
- `supabase/migrations/`
  SQL migrations applied to the shared Supabase project

## Current Admin Scope

The first implemented CMS slice covers:

- admin overview metrics
- subject/topic/subtopic management
- test creation with structured `settings`
- programming problem catalog management

## Environment

Copy `.env.example` to `.env` and fill:

- `VITE_API_BASE_URL`
- `SUPABASE_URL`
- `SUPABASE_ANON_KEY`
- `SUPABASE_SERVICE_ROLE_KEY`

The backend currently uses the Supabase service-role key so it can safely perform admin-side reads and writes.

## Run Locally

Frontend:

```bash
cd frontend
npm install
npm run dev
```

Backend:

```bash
cd backend
python -m venv .venv
.venv\\Scripts\\activate
pip install -r requirements.txt
uvicorn app.main:app --reload
```

Docker:

```bash
docker compose up --build
```
