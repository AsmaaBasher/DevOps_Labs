# Week 7: Docker Compose و container registries

## الأهداف
- تشغّل أكتر من service مع بعض بملف `compose.yaml`.
- networks و volumes و env vars جوه Compose.
- تعمل push لـ image على registry، وتنزّلها تاني.

## الخطوات
```bash
lab open 07 && cd "$LAB_ROOT/work/week07"
cp "$LAB_ROOT"/labs/week06-docker/starter/{app.py,Dockerfile} .
cp "$LAB_ROOT"/labs/week07-compose-registry/starter/* .
```
1. اقرا `compose.yaml` و `nginx.conf`. فيه service اسمها `api` (التطبيق بتاع Week 6)، وقدامها `proxy` (nginx) على port 8080.
2. ```bash
   docker compose up -d --build
   docker compose ps
   curl -s localhost:8080/health          # بيعدّي على nginx للـ api
   docker compose logs api
   ```
3. **scale:**
   ```bash
   docker compose up -d --scale api=3
   docker compose ps
   ```
   nginx بيوصل لـ `api` بالاسم، و Docker DNS بيرجّع كل الـ containers.
4. **registry محلي:**
   ```bash
   docker run -d --name registry -p 5000:5000 registry:3
   docker tag netinv-api:0.1 localhost:5000/netinv-api:0.1
   docker push localhost:5000/netinv-api:0.1
   curl -s localhost:5000/v2/_catalog
   docker image rm localhost:5000/netinv-api:0.1 && docker pull localhost:5000/netinv-api:0.1
   ```
   الـ push لـ GitHub Container Registry (ghcr.io) هيبقى أوتوماتيك من الـ CI في Week 13.
5. `lab check 07`
6. التنضيف: `docker compose down` و `docker rm -f registry`.

## Missions
1. ضيف `healthcheck` للـ service `api` في `compose.yaml`، وخلّي `proxy` يستنى لحد ما الـ api يبقى healthy.
   <details><summary>Hint</summary><code>depends_on</code> مع <code>condition: service_healthy</code>. والـ healthcheck ممكن يستخدم Python نفسه لأن curl مش في الـ slim image.</details>
2. انقل الـ PORT لملف `.env` بدل ما يتكتب جوه `compose.yaml`.

## المصادر
- [Docker Compose Quickstart](https://docs.docker.com/compose/gettingstarted/) · [Compose file reference](https://docs.docker.com/reference/compose-file/) · [Deploy a registry server](https://distribution.github.io/distribution/about/deploying/)
