# AI Assistant Bot

A small local AI chatbot app that runs in the browser and uses Ollama + LangChain for local model inference.

## Features

- Browser-based chat interface
- Runs locally on your machine
- Uses your Ollama model for privacy and speed
- One-click startup on Windows

## Requirements

- Python 3.12+
- Ollama installed and running
- A downloaded model such as `llama3.2`

## One-click startup on Windows

Double-click the file below:

- [run.bat](run.bat)

This will start the FastAPI app and open the browser automatically.

## Manual run

```powershell
Set-Location "C:\Users\LENOVO\Downloads\one\AI assistant bot"
& ".\.venv\Scripts\python.exe" -m uvicorn main:app --host 0.0.0.0 --port 8000
```

Then open:

```text
http://localhost:8000
```

## Pull the model

```powershell
ollama pull llama3.2
```

## GitHub setup

```bash
git init
git add .
git commit -m "Initial AI assistant bot"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
git push -u origin main
```

## Notes

- The app is designed for local use and does not require cloud APIs.
- If the model is not available, run `ollama pull llama3.2` first.
