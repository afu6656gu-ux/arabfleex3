# Arab Fleex Telegram bot on Railway.
# Railway's new builder ignored the nixpacks.toml aptPkgs, so ffmpeg was
# missing at runtime (Errno 2). A Dockerfile installs it explicitly.
FROM python:3.12-slim

# ffmpeg is required by the bot for local encodes and watermarks
RUN apt-get update \
    && apt-get install -y --no-install-recommends ffmpeg \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY bot.py logo_only.png logo_text.png .

CMD ["python", "bot.py"]
