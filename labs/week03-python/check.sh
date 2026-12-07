#!/usr/bin/env bash
source "$(dirname "$0")/../../bin/lab-lib.sh"
W="$WORK/week03"
check "venv موجود" test -x "$W/.venv/bin/python"
check "requirements.txt فيه pytest" grep -qi '^pytest==' "$W/requirements.txt"
check "check_ip اتكمّلت (مفيش NotImplementedError)" bash -c "! grep -q NotImplementedError '$W/validator.py'"
( cd "$W" 2>/dev/null && .venv/bin/python validator.py inventory.csv >/dev/null 2>&1 ); rc=$?
check "الـ validator بيرجع 1 على inventory.csv" test "$rc" = 1
check "الـ tests بتعدّي" bash -c "cd '$W' && .venv/bin/python -m pytest -q"
( cd "$W" 2>/dev/null && .venv/bin/python validator.py nothing.csv >/dev/null 2>&1 ); rc=$?
if [ "$rc" = 2 ]; then ok "Mission 1: ملف مش موجود بيرجع 2"; else info "Mission 1 (اختياري): ملف مش موجود بيرجع $rc والمطلوب 2"; fi
summary
