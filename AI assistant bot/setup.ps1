$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$venvPython = Join-Path $projectRoot ".venv\Scripts\python.exe"

if (-not (Test-Path $venvPython)) {
    Write-Host "Creating virtual environment..."
    python -m venv (Join-Path $projectRoot ".venv")
}

Write-Host "Installing project dependencies..."
& $venvPython -m pip install --upgrade pip
& $venvPython -m pip install -e $projectRoot

Write-Host "Setup complete. Run .\run.ps1 to start the app."
