#!/usr/bin/env bash
source "$(dirname "$0")/../../bin/lab-lib.sh"
F="$LAB_ROOT/.github/workflows/ci.yml"
check ".github/workflows/ci.yml موجود" test -f "$F"
if have yamllint; then check "YAML سليم" yamllint -d relaxed "$F"; fi
check "بيشتغل على push" file_has "$F" '^\s*push:'
check "فيه pytest" file_has "$F" 'pytest'
check "مجلد app فيه tests" test -f "$LAB_ROOT/app/test_validator.py"
if have gh && gh auth status >/dev/null 2>&1; then
  last=$(gh run list --limit 1 --json conclusion -q '.[0].conclusion' 2>/dev/null)
  if [ "$last" = "success" ]; then ok "آخر workflow run نجح"; else info "آخر run: ${last:-مفيش}. افتح تبويب Actions"; fi
else skip "gh مش متوصل، فمش هقدر أشوف الـ runs"; fi
summary
