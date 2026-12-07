# netinv-platform

> أداة validation لـ network inventory، معمولة كـ service، ومعاها pipeline كامل من الـ commit لحد Kubernetes.

## Architecture
```mermaid
flowchart LR
  dev[Developer] -->|PR| gh[GitHub]
  gh -->|CI: lint + test| ci[Actions]
  ci -->|CD: build + push| ghcr[(ghcr.io)]
  ghcr --> k8s[Kubernetes]
  k8s --> prom[Prometheus] --> graf[Grafana]
```

## Run locally
```bash
docker compose up -d
curl localhost:8080/health
```

## What I learned / next steps
- ...
