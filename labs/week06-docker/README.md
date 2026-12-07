# Week 6: Docker

## الأهداف
- الفرق بين image و container، والـ layers.
- تكتب Dockerfile لتطبيق Python صغير، وتبنيه وتشغّله.
- volumes و networks، وتشخيص container واقع.

## ليه؟
الـ container بيشيل التطبيق ومعاه بيئته، فبيشتغل بنفس الشكل على جهازك وفي الـ CI وعلى Kubernetes.

## الخطوات
```bash
lab open 06 && cd "$LAB_ROOT/work/week06"
cp "$LAB_ROOT"/labs/week06-docker/starter/* .
```
1. **أول container:**
   ```bash
   docker run --rm hello-world
   docker run --rm -it ubuntu:24.04 bash    # جوه container. اكتب exit للخروج
   ```
2. **ابني الـ image:**
   ```bash
   cat Dockerfile          # اقرا الشرح جوه الملف
   docker build -t netinv-api:0.1 .
   docker image ls netinv-api
   docker history netinv-api:0.1          # الـ layers
   ```
3. **شغّله:**
   ```bash
   docker run -d --name api -p 8080:8080 netinv-api:0.1
   docker ps
   curl -s localhost:8080/health
   docker logs api
   ```
   Codespaces هيعمل forward للـ port 8080 لوحده، وتقدر تفتحه من تبويب **Ports**.
4. **volume:**
   ```bash
   docker volume create netinv-data
   docker run --rm -v netinv-data:/data alpine sh -c 'echo saved > /data/x && cat /data/x'
   docker run --rm -v netinv-data:/data alpine cat /data/x     # البيانات فضلت
   ```
5. **network:** (ده المكان اللي خلفيتك في الشبكات بتفرق فيه)
   ```bash
   docker network create labnet
   docker run -d --name web --network labnet nginx:alpine
   docker run --rm --network labnet alpine wget -qO- http://web | head -n 4    # DNS باسم الـ container
   docker network inspect labnet | jq '.[0].IPAM.Config, .[0].Containers'
   ```
6. **تنضيف:**
   ```bash
   docker rm -f api web && docker network rm labnet
   ```
7. `lab check 06` (الـ check محتاج الـ image `netinv-api:0.1` والـ volume `netinv-data`.)

## Missions
1. صغّر الـ image: جرّب base أصغر وقارن بـ `docker image ls`.
   <details><summary>Hint</summary>فيه tag لـ python فيه كلمة <code>slim</code>.</details>
2. خلّي الـ container يشتغل بمستخدم مش root.
   <details><summary>Hint</summary><code>RUN useradd ...</code> و <code>USER</code> في الـ Dockerfile. واتأكد بـ <code>docker exec api id</code>.</details>

## Ticket: الـ container بيقف على طول
`docker ps` فاضي، و `docker ps -a` بيقول `Exited (1)`.
<details><summary>إزاي تشخّص</summary><code>docker logs &lt;name&gt;</code> أول حاجة. غالباً الـ app عملت crash (import ناقص أو ملف مش موجود). والـ container بيعيش طول ما الـ process الأساسي شغال.</details>

## المصادر
- [Writing a Dockerfile](https://docs.docker.com/get-started/docker-concepts/building-images/writing-a-dockerfile/) · [Docker: Get started](https://docs.docker.com/get-started/) · [Networking overview](https://docs.docker.com/engine/network/)
