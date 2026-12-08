param([string]$PhpDir='E:\xampp\php')
$ErrorActionPreference='Stop'; Set-Location $PSScriptRoot
if(Test-Path "$PhpDir\php.exe"){$env:Path="$PhpDir;$env:Path"}
Push-Location backend
try {php artisan test --filter 'FtrAuthTest|FtrInspectionTest|NcrValidatorTest|Phase9Test'; if($LASTEXITCODE){throw 'PHP tests failed'}} finally {Pop-Location}
Push-Location ai-service
try { .\.venv\Scripts\python.exe -m pytest -q -p no:cacheprovider; if($LASTEXITCODE){throw 'Python tests failed'}} finally {Pop-Location}
