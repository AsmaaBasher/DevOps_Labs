#!/usr/bin/env bash
source "$(dirname "$0")/../../bin/lab-lib.sh"
W="$WORK/week01"
check "configs/r1.cfg و configs.bak موجودين" test -f "$W/configs/r1.cfg" -a -d "$W/configs.bak"
check "app.log فيه 5 سطور" test "$(wc -l < "$W/app.log" 2>/dev/null)" = 5
check "errors.count = 2" test "$(tr -d '[:space:]' < "$W/errors.count" 2>/dev/null)" = 2
check "tree متسطب" have tree
check "~/bin/hello قابل للتشغيل" test -x "$HOME/bin/hello"
check "~/bin في الـ PATH جوه ~/.bashrc" grep -q 'HOME/bin' "$HOME/.bashrc"
check "SSH key من نوع ed25519" test -f "$HOME/.ssh/id_ed25519.pub"
check "backup/r1.cfg موجود (rsync بالـ slash الصح)" test -f "$W/backup/r1.cfg"
summary
