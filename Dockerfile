# ---- builder stage ----
FROM python:3.12-slim AS builder

WORKDIR /build

# Create a virtual environment to copy into the runtime image
RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

# Install dependencies
COPY app/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# ---- runtime stage ----
FROM python:3.12-slim AS runtime

# Create non-root user
RUN useradd -m -u 10001 appuser

WORKDIR /app

# Copy the venv from builder
COPY --from=builder /opt/venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

# Copy application code
COPY app/ /app/

# Expose HTTP port
EXPOSE 8080

# Healthcheck without curl/wget (keeps image smaller)
HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
  CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8080/health').read()" || exit 1

# Use a production WSGI server
USER appuser
CMD ["gunicorn", "-b", "0.0.0.0:8080", "app:app"]

