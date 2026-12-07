#!/usr/bin/env bash
source "$(dirname "$0")/../../bin/lab-lib.sh"
W="$WORK/week04"; S="$W/healthcheck.sh"
check "healthcheck.sh موجود و executable" test -x "$S"
check "مفيش TODO متساب" bash -c "! grep -q 'TODO' '$S'"
if have shellcheck; then check "shellcheck نضيف" shellcheck "$S"; else skip "shellcheck مش متسطب"; fi
"$S" >/dev/null 2>&1; rc=$?; check "من غير argument → exit 2" test "$rc" = 2
printf '127.0.0.1\n' > /tmp/hc-up.txt
"$S" /tmp/hc-up.txt >/dev/null 2>&1; rc=$?; check "كل الـ hosts UP → exit 0" test "$rc" = 0
printf '127.0.0.1\n192.0.2.250\n' > /tmp/hc-down.txt
"$S" /tmp/hc-down.txt >/dev/null 2>&1; rc=$?; check "host واقع → exit 1" test "$rc" = 1
check "perm-test بـ 640" test "$(stat -c '%a' "$W/perm-test" 2>/dev/null)" = 640
info "جزء systemd و journald و disks بيتعمل على الـ VM، ومالوش check هنا."
summary
