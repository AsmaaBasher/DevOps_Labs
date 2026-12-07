#!/usr/bin/env bash
source "$(dirname "$0")/../../bin/lab-lib.sh"
check "Ingress netinv موجود" kubectl get ingress netinv
if have minikube && minikube ip >/dev/null 2>&1; then
  check "netinv.local/health بيرد عن طريق الـ Ingress" bash -c "curl -fs --max-time 5 --resolve netinv.local:80:\$(minikube ip) http://netinv.local/health | grep -q ok"
else skip "minikube مش شغال"; fi
check "Helm release netinv موجود" bash -c "helm list -q | grep -qx netinv"
check "عملت helm upgrade (revision ≥ 2)" bash -c "test \$(helm history netinv -o json 2>/dev/null | jq length) -ge 2"
summary
