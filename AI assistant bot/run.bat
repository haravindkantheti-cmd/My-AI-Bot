@echo off
setlocal

set PROJECT_ROOT=%~dp0
cd /d "%PROJECT_ROOT%"
set VENV_PYTHON=%PROJECT_ROOT%.venv\Scripts\python.exe
set APP_URL=http://localhost:8000

if not exist "%VENV_PYTHON%" (
    echo Virtual environment not found. Run setup.bat first.
    pause
    exit /b 1
)

echo Starting AI assistant on %APP_URL%
start "AI Assistant Server" /b "%VENV_PYTHON%" -m uvicorn main:app --host 0.0.0.0 --port 8000 --reload

for /l %%A in (1,1,30) do (
    powershell -NoProfile -Command "try { Invoke-WebRequest -Uri '%APP_URL%/health' -UseBasicParsing -TimeoutSec 1 | Out-Null; exit 0 } catch { exit 1 }"
    if not errorlevel 1 goto server_ready
    timeout /t 1 /nobreak >nul
)

echo The server did not become ready at %APP_URL%.
pause
exit /b 1

:server_ready
start "" "%APP_URL%"

endlocal
