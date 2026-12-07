#!/usr/bin/env bash
source "$(dirname "$0")/../../bin/lab-lib.sh"
for c in git python3 docker kubectl minikube helm terraform aws gh; do check "$c متسطب" have "$c"; done
check "ansible متسطب (في ~/.venvs/tools)" have ansible-playbook
check "Docker daemon شغال" docker info
check "work/week00/started.txt موجود" test -f "$WORK/week00/started.txt"
summary
