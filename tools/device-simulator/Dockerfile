# Stage 1: Builder
FROM python:3.11-slim AS builder

WORKDIR /build

COPY requirements.txt .
RUN pip install --no-cache-dir --user -r requirements.txt

COPY . .

# Stage 2: Runtime
FROM python:3.11-slim

WORKDIR /app

RUN useradd --create-home --shell /bin/bash appuser

COPY --from=builder /root/.local /home/appuser/.local
COPY --from=builder /build /app

USER appuser
ENV PATH=/home/appuser/.local/bin:$PATH

CMD ["sh", "-c", "python main.py --device-id ${DEVICE_ID}"]