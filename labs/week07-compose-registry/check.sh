#!/usr/bin/env bash
source "$(dirname "$0")/../../bin/lab-lib.sh"
W="$WORK/week07"
check "compose.yaml موجود" test -f "$W/compose.yaml"
check "compose.yaml سليم" bash -c "cd '$W' && docker compose config -q"
check "الـ proxy بيرد على /health" bash -c "curl -fs localhost:8080/health | grep -q ok"
check "الـ registry المحلي فيه netinv-api" bash -c "curl -fs localhost:5000/v2/_catalog | grep -q netinv-api"
summary
