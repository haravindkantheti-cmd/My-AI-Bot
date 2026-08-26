$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectRoot
$venvPython = Join-Path $projectRoot ".venv\Scripts\python.exe"
$appUrl = "http://localhost:8000"

if (-not (Test-Path $venvPython)) {
    Write-Error "Virtual environment not found. Run setup.ps1 first."
    exit 1
}

Write-Host "Starting AI assistant on $appUrl"
Start-Process -FilePath $venvPython -WorkingDirectory $projectRoot -ArgumentList '-m', 'uvicorn', 'main:app', '--host', '0.0.0.0', '--port', '8000', '--reload'

$ready = $false
for ($attempt = 1; $attempt -le 30; $attempt++) {
    try {
        Invoke-WebRequest -Uri "$appUrl/health" -UseBasicParsing -TimeoutSec 1 | Out-Null
        $ready = $true
        break
    } catch {
        Start-Sleep -Seconds 1
    }
}

if (-not $ready) {
    Write-Error "The server did not become ready at $appUrl."
    exit 1
}

Start-Process $appUrl
