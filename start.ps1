param([string]$PhpDir='E:\xampp\php')
$ErrorActionPreference='Stop'
Set-Location $PSScriptRoot
if(Test-Path "$PhpDir\php.exe"){$env:Path="$PhpDir;$env:Path"}
foreach($p in 'backend\.env','backend\vendor\autoload.php','ai-service\.venv\Scripts\python.exe','frontend\node_modules'){if(!(Test-Path $p)){throw "Missing $p. Run setup.ps1 first."}}
foreach($port in 8000,8001,5173){if(Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue){throw "Port $port already in use. Stop the existing service first."}}
function Launch($dir,$command){Start-Process powershell.exe -WorkingDirectory (Join-Path $PSScriptRoot $dir) -ArgumentList '-NoExit','-Command',$command}
Launch 'ai-service' '.\.venv\Scripts\python.exe -m uvicorn main:app --host 127.0.0.1 --port 8001'
Launch 'backend' 'php artisan serve --host=127.0.0.1 --port=8000'
Launch 'backend' 'php artisan queue:work database --sleep=1 --tries=3 --timeout=120'
Launch 'frontend' 'npm.cmd run dev'
Write-Host 'Open http://127.0.0.1:5173 when services are ready. Stop each window with Ctrl+C.'
