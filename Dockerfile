FROM python:3.11-slim

WORKDIR /app

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

COPY pyproject.toml .
COPY dockerfile_generator_ai_mcp ./dockerfile_generator_ai_mcp
COPY src/ ./src/ 2>/dev/null || true

RUN pip install --no-cache-dir mcp httpx pydantic

EXPOSE 8000

CMD ["python", "-m", "dockerfile_generator_ai_mcp"]
