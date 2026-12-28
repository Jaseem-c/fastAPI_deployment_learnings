
import os
from contextlib import asynccontextmanager
from prometheus_fastapi_instrumentator import Instrumentator
import psycopg
from fastapi import FastAPI
from pydantic import BaseModel

from psycopg.rows import dict_row
import json
import logging
from datetime import datetime, timezone

class JSONFormatter(logging.Formatter):
    def format(self, record):
        log_data = {
            "timestamp": datetime.now(timezone.utc).isoformat(),
            "level": record.levelname,
            "logger": record.name,
            "message": record.getMessage(),
        }

        if record.exc_info:
            log_data["exception"] = self.formatException(record.exc_info)

        return json.dumps(log_data)


handler = logging.StreamHandler()
handler.setFormatter(JSONFormatter())

logger = logging.getLogger()
logger.setLevel(logging.INFO)
logger.handlers.clear()
logger.addHandler(handler)


logger = logging.getLogger(__name__)

DATABASE_URL = os.getenv("DATABASE_URL")


@asynccontextmanager
async def lifespan(app: FastAPI):
    with psycopg.connect(DATABASE_URL) as conn:
        conn.execute("""
            CREATE TABLE IF NOT EXISTS visits (
                id SERIAL PRIMARY KEY,
                visitor VARCHAR(100) NOT NULL,
                created_at TIMESTAMPTZ DEFAULT NOW()
            )
        """)
    yield


app = FastAPI(lifespan=lifespan)
Instrumentator().instrument(app).expose(app)

class VisitCreate(BaseModel):
    visitor: str


@app.get("/")
def home():
    logger.info("Home endpoint accessed")
    return {
        "message": "Hello from FastAPI Docker deployment!",
        "status": "running"
    }


@app.get("/health")
def health():
    logger.info("Health check requested")
    return {"status": "healthy"}


@app.post("/visits")
def create_visit(visit: VisitCreate):
    with psycopg.connect(DATABASE_URL, row_factory=dict_row) as conn:
        result = conn.execute(
            """
            INSERT INTO visits (visitor)
            VALUES (%s)
            RETURNING id, visitor, created_at
            """,
            (visit.visitor,)
        ).fetchone()

    return result


@app.get("/visits")
def get_visits():
    with psycopg.connect(DATABASE_URL, row_factory=dict_row) as conn:
        results = conn.execute(
            "SELECT id, visitor, created_at FROM visits ORDER BY id"
        ).fetchall()

    return results

@app.get("/test-error")
def test_error():
    try:
        result = 10 / 0
        return {"result": result}
    except Exception:
        logger.exception("Test error occurred")
        return {"error": "Something went wrong"}
