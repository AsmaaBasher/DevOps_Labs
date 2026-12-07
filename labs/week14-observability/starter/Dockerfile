FROM python:3-slim
WORKDIR /app
RUN pip install --no-cache-dir prometheus-client
COPY app.py .
CMD ["python", "app.py"]
