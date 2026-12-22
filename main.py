from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def home():
    return {
        "message": "Hello from FastAPI!",
        "server": "Google Cloud VPS",
        "status": "deployed successfully"
    }

@app.get("/health")
def health():
    return {"status": "healthy"}
