@echo off
setlocal

set PROJECT_ROOT=%~dp0
set VENV_PYTHON=%PROJECT_ROOT%.venv\Scripts\python.exe

if not exist "%VENV_PYTHON%" (
    echo Creating virtual environment...
    python -m venv "%PROJECT_ROOT%.venv"
)

echo Installing dependencies...
"%VENV_PYTHON%" -m pip install --upgrade pip
"%VENV_PYTHON%" -m pip install -e "%PROJECT_ROOT%"

echo Setup complete.

echo Run run.bat to start the app.
endlocal
