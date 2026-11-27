FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

RUN pip install --no-cache-dir discord.py python-dotenv

COPY haruka.py ./
COPY assets ./assets

RUN useradd --create-home --shell /usr/sbin/nologin haruka \
    && chown -R haruka:haruka /app

USER haruka

CMD ["python", "haruka.py"]
