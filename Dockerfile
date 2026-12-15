FROM python:3.11-slim

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1

WORKDIR /app

# System deps: libatomic1 is required by Playwright's bundled Node.js driver
# since Playwright 1.65. ca-certificates/curl help with HTTPS/WSS.
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    libatomic1 \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt \
    && python -c "import httpx, playwright; print('deps ok:', httpx.__version__)"

COPY . .
RUN mkdir -p results

CMD ["python", "scheduler.py"]
