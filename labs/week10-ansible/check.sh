#!/usr/bin/env bash
source "$(dirname "$0")/../../bin/lab-lib.sh"
W="$WORK/week10"
check "ansible-playbook متسطب" have ansible-playbook
check "out/r1.cfg و out/r2.cfg موجودين" test -f "$W/out/r1.cfg" -a -f "$W/out/r2.cfg"
check "الـ hostname اتطبع صح" grep -q 'hostname core-r1' "$W/out/r1.cfg"
out=$(cd "$W" && ansible-playbook -i inventory.yml site.yml 2>&1)
if echo "$out" | grep -q 'ok=' && ! echo "$out" | grep -Eq 'changed=[1-9]'; then ok "idempotent: التشغيل التاني changed=0"; else bad "التشغيل التاني غيّر حاجة (مش idempotent)"; fi
summary
