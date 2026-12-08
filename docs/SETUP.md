# Setup and troubleshooting

Follow the root README quick setup. PHP, Composer, Python and Node must be on PATH; setup.ps1 prepends the specified PHP directory. Optional setup parameters: -DbName c360_native -DbUser root -DbPort 3306; they apply only when creating backend/.env. Create the chosen database first.

## Services
- React/Vite: 127.0.0.1:5173
- Laravel API: 127.0.0.1:8000
- FastAPI: 127.0.0.1:8001 (health: /health)
- MySQL/MariaDB: 127.0.0.1:3306
- Queue worker: separate PowerShell window

## Troubleshooting
If migration fails, check MySQL is running, database exists and DB credentials in backend/.env match XAMPP. If pdo_mysql is missing, enable it in the PHP CLI ini (php --ini). If a port is occupied, stop the conflicting process before start.ps1. If AI fails, check FastAPI and matching AI_INTERNAL_KEY values in both environment files. If a report remains queued, check the worker window. Expired PDF links can be refreshed from report history. Stop the four service windows with Ctrl+C; restart using start.ps1. Do not use migrate:fresh on valuable data.

## Tests
Use a disposable seeded database; inspect test configuration first.
```powershell
powershell -ExecutionPolicy Bypass -File .\test.ps1 -PhpDir "C:\xampp\php"
```
The N2 benchmark is a separate package, not required for setup. See PERFORMANCE.md.
