# C360 FTR Inspection Assistant | Windows Native Edition

Praveen Kumar Mandula | Additional implementation | December 2026

A construction quality inspection prototype with deterministic checklist results, AI-assisted NCR drafting, human approval and asynchronous PDF reports. This alternative edition is not a replacement for the original SQL Server/Redis assignment submission.

## Technology stack
Laravel 12 / PHP 8.2+ (subject to locked dependency requirements), React / TypeScript / Vite, Python 3.12 / FastAPI, XAMPP MySQL/MariaDB, database queues and cache locks, JWT, private local PDF storage. Tested on Windows with PHP 8.5 and Node 24. No Docker, Ubuntu, SQL Server or Redis service required.

## Quick setup (Windows)
Install XAMPP, Composer 2, Python 3.12 with py launcher, Node 24/npm and Git. Enable pdo_mysql, mbstring, openssl, curl, fileinfo, XML, tokenizer and zip in PHP. Start MySQL and Apache in XAMPP (Apache is for phpMyAdmin). Open http://localhost/phpmyadmin and execute:
```sql
CREATE DATABASE IF NOT EXISTS c360_native CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```
Clone or extract the native source, then open PowerShell in its root. Replace the PHP directory with your actual XAMPP path.
```powershell
powershell -ExecutionPolicy Bypass -File .\setup.ps1 -PhpDir "C:\xampp\php"
powershell -ExecutionPolicy Bypass -File .\start.ps1 -PhpDir "C:\xampp\php"
```
Setup installs dependencies, creates environment files and keys, migrates/seeds and builds React. Existing environment files are preserved. Default database credentials are root / empty password / port 3306; edit backend/.env if different and rerun setup. Keep the four service windows and MySQL running. Open http://127.0.0.1:5173. Stop services with Ctrl+C in each window.

## Demo
QC Engineer: QC001 / demo123. QA Manager: QA001 / demo123. Select inspection week 2026-W49. Use QC to triage and accept a valid failed inspection; generate a report and download the PDF. QA can retry authorized failed reports. AI usage uses UTC execution week, not inspection week. Mock mode is default; live Claude requires credentials and is unverified.

## Verification
Candidate-reported native run: 13 Laravel tests (58 assertions), 9 Python tests, all passed. Manual login and PDF download successful. N2 isolated benchmark: 5,000 inspections / 40 projects, 1.599 s worker, 2.029 s process, 32 MiB PHP peak allocator, 761,668-byte PDF. Concurrent 200/202 with one report and queue row; controlled failure recovery on attempt four. Hard crash not tested.

## Documentation
- [Setup and troubleshooting](docs/SETUP.md)
- [Architecture and security](docs/ARCHITECTURE.md)
- [API reference](docs/API.md)
- [Acceptance and limitations](docs/ACCEPTANCE.md)
- [Performance](docs/PERFORMANCE.md)
- [Screenshots](docs/SCREENSHOTS.md)
- [AI assistance](docs/AI-ASSISTANCE.md)
- [Application setup PDF](docs/C360_Native_Application_Setup.pdf)

Use only as a local demo. Never commit .env files, dependencies, generated PDFs, credentials or benchmark databases. The original assignment remains the primary submission. The native repository's latest pushed commit has not been independently verified.
