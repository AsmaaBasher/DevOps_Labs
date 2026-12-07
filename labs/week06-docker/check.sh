#!/usr/bin/env bash
source "$(dirname "$0")/../../bin/lab-lib.sh"
check "Docker daemon شغال" docker info
check "image netinv-api:0.1 موجودة" docker image inspect netinv-api:0.1
check "volume netinv-data موجود" docker volume inspect netinv-data
cid=$(docker run -d -p 18080:8080 netinv-api:0.1 2>/dev/null)
if [ -n "$cid" ]; then
  sleep 2
  check "/health بيرد ok" bash -c "curl -fs localhost:18080/health | grep -q ok"
  docker rm -f "$cid" >/dev/null 2>&1
else bad "مش قادر أشغّل netinv-api:0.1"; fi
summary
