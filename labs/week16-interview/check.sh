#!/usr/bin/env bash
source "$(dirname "$0")/../../bin/lab-lib.sh"
A="$WORK/week16/answers.md"
check "answers.md موجود" test -f "$A"
empty=$(grep -c -E '^\s*- إجابتي:?\s*$' "$A" 2>/dev/null || echo 99)
total=$(grep -c 'إجابتي' "$A" 2>/dev/null || echo 0)
info "أسئلة لسه من غير إجابة: $empty من $total"
check "جاوبت على كل الأسئلة" test "$empty" = 0
summary
