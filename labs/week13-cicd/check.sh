#!/usr/bin/env bash
source "$(dirname "$0")/../../bin/lab-lib.sh"
F="$LAB_ROOT/.github/workflows/cd.yml"
check "cd.yml موجود" test -f "$F"
check "build بيستنى test (needs: test)" file_has "$F" 'needs:\s*test'
check "permissions فيها packages: write" file_has "$F" 'packages:\s*write'
img=$(kubectl get deploy netinv-api -o jsonpath='{.spec.template.spec.containers[0].image}' 2>/dev/null)
if [[ "$img" == ghcr.io/* ]]; then ok "الـ deployment شغال بـ image من ghcr.io"; else bad "الـ deployment لسه بـ image محلية ($img)"; fi
ready=$(kubectl get deploy netinv-api -o jsonpath='{.status.readyReplicas}' 2>/dev/null)
check "الـ pods جاهزة بعد الـ deploy" test "${ready:-0}" -ge 1
summary
