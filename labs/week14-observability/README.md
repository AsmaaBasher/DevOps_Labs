# Week 14: Observability: Prometheus و Grafana و logs و alerts

## الأهداف
- الفرق بين metrics و logs و traces.
- تطبيق بيطلع metrics، و Prometheus بيعمل لها scrape، وتسأل عليها بـ PromQL.
- Dashboard في Grafana، و alert rule.

## الخطوات
```bash
lab open 14 && cd "$LAB_ROOT/work/week14"
cp -r "$LAB_ROOT"/labs/week14-observability/starter/* .
docker compose up -d --build
docker compose ps
```
1. **الـ app:** `curl -s localhost:8000/ | head` بيعرض الـ metrics بصيغة Prometheus (`prometheus-client`).
2. **Prometheus:** افتح port 9090 من تبويب **Ports**.
   - **Status → Targets:** المفروض `app` و `prometheus` يبقوا UP.
   - جرّب في **Graph:**
     ```promql
     up
     rate(app_requests_total[1m])
     histogram_quantile(0.95, rate(app_request_seconds_bucket[5m]))
     ```
3. **Grafana:** افتح port 3000. الـ admin password متحدد في `compose.yaml` (`GF_SECURITY_ADMIN_PASSWORD`)، وده للـ lab بس. ضيف Data source: Prometheus بالـ URL `http://prometheus:9090`، واعمل panel بـ `rate(app_requests_total[1m])`.
4. **Alert:** `alerts.yml` فيه rule بتضرب لو الـ app وقع. جرّب:
   ```bash
   docker compose stop app
   ```
   استنى دقيقة، وافتح **Alerts** في Prometheus. وبعدين `docker compose start app`.
5. **Logs:** `docker compose logs -f app`. وعلى الـ VM استخدم `journalctl` (Week 4).
6. `lab check 14`
7. التنضيف: `docker compose down`.

## ربط بالشبكات
ده نفس SNMP polling (Prometheus = poller) ونفس syslog (logs)، بس الـ pull بيحصل على HTTP، والـ metrics عليها labels.

## المصادر
- [Prometheus: Getting started](https://prometheus.io/docs/prometheus/latest/getting_started/) · [Alerting rules](https://prometheus.io/docs/prometheus/latest/configuration/alerting_rules/) · [Python client](https://prometheus.github.io/client_python/) · [Run Grafana Docker image](https://grafana.com/docs/grafana/latest/setup-grafana/installation/docker/) · [Google SRE book: Monitoring Distributed Systems](https://sre.google/sre-book/monitoring-distributed-systems/)
