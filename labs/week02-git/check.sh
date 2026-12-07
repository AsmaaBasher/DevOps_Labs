#!/usr/bin/env bash
source "$(dirname "$0")/../../bin/lab-lib.sh"
R="$WORK/week02/netinv"
check "repo موجود" test -d "$R/.git"
check "فيه 4 commits على الأقل" test "$(git -C "$R" rev-list --count HEAD 2>/dev/null || echo 0)" -ge 4
check "فيه merge commit (حليت conflict)" test -n "$(git -C "$R" log --merges --oneline 2>/dev/null | head -n1)"
check "site.yaml مافيهوش علامات conflict" bash -c "! grep -q '<<<<<<<' '$R/site.yaml'"
check ".gitignore فيه .env" grep -qx '.env' "$R/.gitignore"
check ".env.example متعمله commit" git -C "$R" ls-files --error-unmatch .env.example
check "tag v0.1.0 موجود" git -C "$R" rev-parse -q --verify refs/tags/v0.1.0
summary
