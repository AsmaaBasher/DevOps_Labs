#!/usr/bin/env bash
source "$(dirname "$0")/../../bin/lab-lib.sh"
check "الـ cluster شغال" kubectl get nodes
ready=$(kubectl get deploy netinv-api -o jsonpath='{.status.readyReplicas}' 2>/dev/null)
check "netinv-api فيه 3 replicas جاهزين" test "${ready:-0}" -ge 3
check "Service netinv-api موجود" kubectl get svc netinv-api
check "ConfigMap netinv-config موجود" kubectl get configmap netinv-config
check "Secret netinv-db موجود" kubectl get secret netinv-db
rev=$(kubectl rollout history deploy/netinv-api 2>/dev/null | grep -cE '^[0-9]+' || true)
check "عملت rollout و undo (فيه أكتر من revision)" test "${rev:-0}" -ge 2
summary
