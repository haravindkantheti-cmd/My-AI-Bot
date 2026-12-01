# AI Assistant Bot

A private, browser-based chat assistant powered by FastAPI, LangChain, and a local Ollama model. Messages are processed locally, so the application does not require a cloud API key.

## Features

- Simple browser chat interface
- Local AI responses through Ollama
- FastAPI backend with a `/chat` endpoint
- Health check at `/health`
- Windows launch scripts that wait for the server before opening the browser

## Requirements

- Windows 10 or later
- Python 3.14 or later
- Ollama
- The `llama3.2` Ollama model

## Installation

1. Install Ollama from [ollama.com](https://ollama.com/download).
2. Open PowerShell and download the model:

	```powershell
	ollama pull llama3.2
	```

3. Open the project directory:

	```powershell
	Set-Location "AI assistant bot"
	```

4. Run the setup script:

	```powershell
	.\setup.bat
	```

	This creates `.venv` and installs the Python dependencies.

## Run the application

For the easiest startup, double-click [run.bat](run.bat). It starts the server and opens:

```text
http://localhost:8000
```

You can also use PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File .\run.ps1
```

Or start the server manually:

```powershell
& ".\.venv\Scripts\python.exe" -m uvicorn main:app --host 0.0.0.0 --port 8000
```

## Test the application

Run the built-in tests with:

```powershell
& ".\.venv\Scripts\python.exe" -m unittest -v
```

Check the server status in a browser or PowerShell:

```powershell
Invoke-WebRequest http://localhost:8000/health -UseBasicParsing
```

## Project structure

```text
AI assistant bot/
├── main.py              # FastAPI application and Ollama integration
├── templates/index.html # Browser chat interface
├── test_app_paths.py    # Application path test
├── pyproject.toml       # Project metadata and dependencies
├── setup.bat            # Windows setup script
├── run.bat              # Windows launcher
└── run.ps1              # PowerShell launcher
```

## Troubleshooting

### The browser cannot connect

Make sure the launcher window is still open and visit `http://localhost:8000`. If necessary, run `setup.bat` first and then run `run.bat` again.

### The assistant cannot reply

Check that Ollama is running and that the model is installed:

```powershell
ollama list
ollama pull llama3.2
```

### PowerShell scripts are blocked

Use `run.bat`, or run the PowerShell script with a temporary policy bypass:

```powershell
powershell -ExecutionPolicy Bypass -File .\run.ps1
```

## License

This project is for personal and educational use.
🚀 Live Website

"Open My AI Chatbot" (https://laptop-packaging-easily-integrity.trycloudflare.com)
