# Personal AI Assistant

A small browser-based AI assistant powered by local Ollama models and LangChain.

## Features
- Browser chat UI
- Local LLM via Ollama
- FastAPI backend

## Run locally

```powershell
cd path\to\project1
.\.venv\Scripts\python -m uvicorn main:app --host 0.0.0.0 --port 8000 --reload
```

Then open:

```text
http://192.168.1.5:8000
```

## Model setup

```powershell
ollama pull llama3.2
```

## GitHub share steps

```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
git push -u origin main
```

Replace `YOUR_USERNAME` and `YOUR_REPO_NAME` with your actual GitHub username and repo name.
