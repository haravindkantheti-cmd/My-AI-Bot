from pathlib import Path

from fastapi import FastAPI, Request
from fastapi.responses import HTMLResponse
from fastapi.templating import Jinja2Templates
from pydantic import BaseModel
from langchain_core.messages import HumanMessage
from langchain_ollama import ChatOllama

BASE_DIR = Path(__file__).resolve().parent
app = FastAPI(title="Personal AI Assistant")
TEMPLATE_DIR = BASE_DIR / "templates"
templates = Jinja2Templates(directory=str(TEMPLATE_DIR))
templates.directory = str(TEMPLATE_DIR)

model = ChatOllama(
    model="llama3.2",
    temperature=0,
)


class ChatRequest(BaseModel):
    message: str


@app.get("/", response_class=HTMLResponse)
async def home(request: Request):
    return templates.TemplateResponse(request, "index.html", {"request": request})


@app.get("/health")
async def health():
    return {"status": "ok"}


@app.post("/chat")
async def chat(request: ChatRequest):
    if not request.message.strip():
        return {"reply": "Please type a message first."}

    try:
        response = model.invoke([HumanMessage(content=request.message)])
        reply = getattr(response, "content", str(response))
        return {"reply": reply}
    except Exception as exc:
        return {"reply": f"Something went wrong. Please make sure Ollama is installed and the model 'llama3.2' is downloaded. Details: {exc}"}


if __name__ == "__main__":
    import uvicorn

    uvicorn.run("main:app", host="0.0.0.0", port=8001, reload=True)


        