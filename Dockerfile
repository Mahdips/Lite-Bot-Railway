# syntax=docker/dockerfile:1
# Lite — Railway (and any single-process container platform) image.
#
# Railway gives a service ONE public port and runs ONE process. Lite runs the
# Telegram polling and the FastAPI web panel in that single process
# (WEB_WITH_BOT=1, no systemd), so nothing else is needed here.
#
# The image is built from the project folder as-is: bot.py, admin_control.py,
# requirements.txt. No secrets are baked in — BOT_TOKEN, ADMIN_IDS and
# WEB_ADMIN_PASSWORD are set as Railway variables and read at runtime.
FROM python:3.12-slim

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    WEB_HOST=0.0.0.0 \
    WEB_WITH_BOT=1 \
    WEB_ONLY=0 \
    DATABASE_FILE=/app/data/bot.db

WORKDIR /app

# Dependencies first: this layer is cached and only rebuilds when
# requirements.txt changes, not on every code edit.
COPY requirements.txt ./
RUN pip install --upgrade pip && pip install -r requirements.txt

# The whole application is these files. tests/ is not needed to run and is
# left out by .dockerignore.
COPY bot.py admin_control.py ./

# Railway mounts the persistent volume at /app/data. Create it in the image
# too so the very first boot (before a volume is attached) still starts.
RUN mkdir -p /app/data

# Railway injects PORT at runtime; bot.py reads WEB_PORT. Mapping it here
# means a changed port in the dashboard can never disagree with the app.
# WEB_PORT stays overridable for a plain `docker run -p 8090:8090`.
EXPOSE 8090

# Liveness for Railway's health check: the panel's login page answers as
# soon as the process is up, before Telegram has finished connecting.
HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
    CMD python -c "import os,urllib.request; urllib.request.urlopen('http://127.0.0.1:%s/admin' % os.environ.get('WEB_PORT','8090'), timeout=4)" || exit 1

CMD ["sh", "-c", "WEB_PORT=${PORT:-8090} exec python bot.py"]
