FROM python:3.12-slim
# Create app inside container
WORKDIR /app
# Install Flask
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
# Copy application
COPY src/app.py .
# Document the application's internal port
EXPOSE 5000

# Docker health check
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 CMD ["python", "-c", "import urllib.request; urllib.request.urlopen('http://localhost:5000/health', timeout=3)"]

# Start the Flask application
CMD ["flask", "--app", "app", "run", "--host=0.0.0.0", "--port=5000"]