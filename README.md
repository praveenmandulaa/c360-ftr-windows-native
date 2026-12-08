# C360 FTR Inspection Assistant — Windows Native Edition

Separate adaptation of the submitted C360 prototype. No Docker, WSL, Ubuntu, SQL Server, Redis server or Azure emulator is required. Original assignment reference pages are retained for context; this edition intentionally does not meet the original infrastructure requirements.

## Prerequisites
- Windows, XAMPP MySQL/MariaDB and Apache (Apache only needed for phpMyAdmin).
- PHP 8.2+ with pdo_mysql, mbstring, openssl, curl, fileinfo, XML, tokenizer, zip; Composer 2.
- Python 3.12 with Windows `py` launcher; Node.js 24 and npm.
- Internet for dependency installation. Original Composer and npm lockfiles retained; unused framework Redis client/Sail dependencies are not running services.

## Setup
1. Extract into `E:\Projects\c360-native` (or any separate directory).
2. Start MySQL and Apache in XAMPP. Open http://localhost/phpmyadmin and run:
   ```sql
   CREATE DATABASE IF NOT EXISTS c360_native CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```
3. Open PowerShell in the extracted project. If XAMPP uses a password, copy `backend/.env.example` to `backend/.env`, set DB_PASSWORD and generate JWT_SECRET and AI_INTERNAL_KEY (each at least 32 random characters); alternatively run setup once to generate secrets, edit the DB password if migration fails, and rerun. Existing environment files are never overwritten.
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\setup.ps1 -PhpDir 'E:\xampp\php'
   powershell -ExecutionPolicy Bypass -File .\start.ps1 -PhpDir 'E:\xampp\php'
   ```
   Optional setup parameters: `-DbName c360_native -DbUser root -DbPort 3306` (used only when creating backend/.env). Create the chosen database first.
4. Open http://127.0.0.1:5173. Login QC001 or QA001, password demo123. Select 2026-W49 for seeded inspections. AI usage uses execution week (UTC).
5. Four terminal windows: Laravel API 8000, FastAPI 8001, database queue worker, React/Vite 5173. Stop with Ctrl+C in each. Restart using start.ps1. Keep XAMPP MySQL running.

## Manual commands
Backend: `composer install`, `php artisan key:generate` (only first time), `php artisan migrate --seed`, `php artisan serve --host=127.0.0.1 --port=8000`.
Worker in separate backend terminal: `php artisan queue:work database --sleep=1 --tries=3 --timeout=120`.
AI: `py -3.12 -m venv .venv`, `.\.venv\Scripts\python.exe -m pip install -r requirements.txt`, `.\.venv\Scripts\python.exe -m uvicorn main:app --host 127.0.0.1 --port 8001`.
Frontend: `npm ci`, `npm run dev`. Setup script generates matching internal keys and Laravel env first.

## Architecture
React -> Vite API proxy -> Laravel -> MySQL/MariaDB. Laravel -> FastAPI -> mock/Claude. Laravel database queue uses jobs/failed_jobs tables and cache_locks for idempotency and worker exclusion. Reports stored privately in backend/storage/app/private/reports, downloaded through Laravel's 15-minute signed local URLs. Do not expose this local demo to the internet. Windows PHP lacks PCNTL, so hard worker timeouts are not guaranteed; stop stuck workers manually before retrying. Queue reservation 240 seconds, execution lock 180 seconds. Production needs a supervised worker and stronger timeout guarantees.

## Test
Run `powershell -ExecutionPolicy Bypass -File .\test.ps1` against a seeded local demo database, preferably separate from important data. With services running, `powershell -ExecutionPolicy Bypass -File .\tests\concurrent-reports.ps1` checks duplicate report requests. Windows PHP development server handles requests serially; this is a duplicate-request smoke test, not proof of parallel contention. Use two API processes with shared DB for a true contention test.

## Acceptance checklist
1031 valid failed draft and accept NCR; 1032 PASS; 1033 injection remains FAIL; 1034 invalid taxonomy; 1035 nonexistent citation; 1036 severity floor; 1037 malformed JSON retries once then manual review. Generate weekly report, wait for done, download PDF; verify QA-only retry, project scope and AI usage. Mock default; live Claude requires AI_PROVIDER=claude, ANTHROPIC_API_KEY and CLAUDE_MODEL in ai-service/.env, then restart FastAPI. Never commit .env.

## Verification status
Adapted from uploaded source archive and phase 10.1 patch. Python mock tests and PHP syntax checked in preparation environment; Windows/XAMPP end-to-end, dependency installation, React build, MySQL tests and live Claude must be verified locally. Previous SQL Server benchmark does not apply to this edition. No vendor/node_modules/venv bundled. The original assignment and its submitted repository are unchanged.
