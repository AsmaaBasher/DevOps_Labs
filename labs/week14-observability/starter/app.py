"""Demo app: generates fake requests and exposes Prometheus metrics on :8000."""
import random
import time

from prometheus_client import Counter, Histogram, start_http_server

REQUESTS = Counter("app_requests_total", "Requests handled", ["status"])
LATENCY = Histogram("app_request_seconds", "Request latency in seconds")

if __name__ == "__main__":
    start_http_server(8000)
    print("metrics on :8000", flush=True)
    while True:
        with LATENCY.time():
            time.sleep(random.uniform(0.01, 0.3))
        REQUESTS.labels(status="500" if random.random() < 0.05 else "200").inc()
