
FROM python:3.11-slim

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

# Install FFmpeg and required system packages
RUN apt-get update && apt-get install -y \
    ffmpeg \
    curl \
    unzip \
    build-essential \
    git \
    && rm -rf /var/lib/apt/lists/*

# Install Deno for yt-dlp JavaScript support
ENV DENO_INSTALL=/root/.deno

RUN curl -fsSL https://deno.land/install.sh | sh

ENV PATH="${DENO_INSTALL}/bin:${PATH}"

WORKDIR /app

# Install Python dependencies
COPY Requirements.txt .

RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r Requirements.txt

# Copy project files
COPY . .

EXPOSE 10000

CMD ["sh", "-c", "streamlit run app.py --server.address 0.0.0.0 --server.port ${PORT:-10000}"]
