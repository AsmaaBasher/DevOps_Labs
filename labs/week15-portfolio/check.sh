#!/usr/bin/env bash
source "$(dirname "$0")/../../bin/lab-lib.sh"
P=$(cat "$WORK/week15/REPO_PATH" 2>/dev/null)
if [ -z "$P" ] || [ ! -d "$P" ]; then bad "اكتب مسار الـ repo في work/week15/REPO_PATH"; summary; exit; fi
for f in README.md app/Dockerfile compose.yaml .github/workflows/ci.yml .github/workflows/cd.yml; do check "$f موجود" test -f "$P/$f"; done
for d in deploy infra ansible monitoring; do check "$d/ موجود" test -d "$P/$d"; done
check "الـ Dockerfile فيه USER (non-root)" grep -q '^USER ' "$P/app/Dockerfile"
check "الـ README فيه mermaid diagram" grep -q 'mermaid' "$P/README.md"
check "فيه merge commits (اشتغلت بـ PRs)" test -n "$(git -C "$P" log --merges --oneline 2>/dev/null | head -n1)"
summary
