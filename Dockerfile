
# 1. Base image
FROM python:3.12-slim

# 2. Working directory inside container
WORKDIR /app

# 3. Copy dependency file
COPY requirements.txt .

# 4. Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copy application code
COPY main.py .

# 6. Create non-root user
RUN useradd -m appuser

# 7. Run as non-root user
USER appuser

# 8. Start FastAPI application
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]

