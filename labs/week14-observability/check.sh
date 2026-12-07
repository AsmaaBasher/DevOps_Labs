#!/usr/bin/env bash
source "$(dirname "$0")/../../bin/lab-lib.sh"
check "الـ app بيطلع metrics" bash -c "curl -fs localhost:8000/ | grep -q app_requests_total"
check "Prometheus شغال" bash -c "curl -fs localhost:9090/-/ready"
check "target app حالته up" bash -c "curl -fs localhost:9090/api/v1/targets | jq -e '.data.activeTargets[] | select(.labels.job==\"app\") | select(.health==\"up\")' >/dev/null"
check "alert rule AppDown اتحمّلت" bash -c "curl -fs localhost:9090/api/v1/rules | grep -q AppDown"
check "Grafana شغال" bash -c "curl -fs localhost:3000/api/health"
summary
