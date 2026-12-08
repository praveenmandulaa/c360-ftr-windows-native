param([string]$PhpDir='E:\xampp\php',[string]$DbName='c360_native',[string]$DbUser='root',[int]$DbPort=3306)
$ErrorActionPreference='Stop'
Set-Location $PSScriptRoot
if(Test-Path "$PhpDir\php.exe"){$env:Path="$PhpDir;$env:Path"}
function Run($exe,[string[]]$arguments){ & $exe @arguments; if($LASTEXITCODE -ne 0){throw "$exe failed ($LASTEXITCODE)"} }
foreach($cmd in 'php','composer','py','npm.cmd'){if(!(Get-Command $cmd -ErrorAction SilentlyContinue)){throw "Missing $cmd. Install it or add it to PATH."}}
if(-not ((php -m) -contains 'pdo_mysql')){throw 'Enable pdo_mysql in php.ini'}
if($DbName -notmatch '^[a-zA-Z0-9_]+$' -or $DbUser -notmatch '^[a-zA-Z0-9_]+$'){throw 'Use simple database and username identifiers.'}
function Secret { $bytes=New-Object byte[] 32; $rng=[Security.Cryptography.RandomNumberGenerator]::Create(); try{$rng.GetBytes($bytes)}finally{$rng.Dispose()}; return [Convert]::ToBase64String($bytes) }
if(!(Test-Path backend\.env)){
 $secret=Secret
 $content=(Get-Content backend\.env.example -Raw).Replace('DB_DATABASE=c360_native',"DB_DATABASE=$DbName").Replace('DB_USERNAME=root',"DB_USERNAME=$DbUser").Replace('DB_PORT=3306',"DB_PORT=$DbPort").Replace('JWT_SECRET=',('JWT_SECRET='+(Secret))).Replace('AI_INTERNAL_KEY=',"AI_INTERNAL_KEY=$secret")
 [IO.File]::WriteAllText((Join-Path $PWD 'backend\.env'),$content,(New-Object Text.UTF8Encoding($false)))
}
if(!(Test-Path ai-service\.env)){
 $key=((Get-Content backend\.env | Where-Object {$_ -match '^AI_INTERNAL_KEY='}) -replace '^AI_INTERNAL_KEY=','')
 if(!$key){throw 'AI_INTERNAL_KEY missing in backend/.env'}
 $content=(Get-Content ai-service\.env.example -Raw).Replace('AI_INTERNAL_KEY=',"AI_INTERNAL_KEY=$key")
 [IO.File]::WriteAllText((Join-Path $PWD 'ai-service\.env'),$content,(New-Object Text.UTF8Encoding($false)))
}
Push-Location backend
try {
 Run composer @('install','--no-interaction','--prefer-dist')
 if((Get-Content .env | Where-Object {$_ -eq 'APP_KEY='})){Run php @('artisan','key:generate')}
 Run php @('artisan','config:clear')
 Run php @('artisan','migrate','--seed','--force')
} finally {Pop-Location}
Push-Location ai-service
try {if(!(Test-Path .venv\Scripts\python.exe)){Run py @('-3.12','-m','venv','.venv')}; Run '.\.venv\Scripts\python.exe' @('-m','pip','install','-r','requirements.txt')} finally {Pop-Location}
Push-Location frontend
try {Run npm.cmd @('ci'); Run npm.cmd @('run','build')} finally {Pop-Location}
Write-Host 'Setup finished. Run start.ps1 to launch the four services.' -ForegroundColor Green
