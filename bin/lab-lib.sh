#!/usr/bin/env bash
# دوال مشتركة لسكريبتات الـ check. اعمل source للملف ده.
PASS=0; FAILS=0
_c(){ [ -t 1 ] && printf '\033[%sm' "$1" || true; }
ok(){   _c 32; printf '  ✔ %s\n' "$*"; _c 0; PASS=$((PASS+1)); }
bad(){  _c 31; printf '  ✘ %s\n' "$*"; _c 0; FAILS=$((FAILS+1)); }
info(){ _c 36; printf '  • %s\n' "$*"; _c 0; }
skip(){ _c 33; printf '  ↷ %s\n' "$*"; _c 0; }
have(){ command -v "$1" >/dev/null 2>&1; }
# check "وصف" command...   → ✔ لو الأمر نجح، ✘ لو فشل
check(){ local d="$1"; shift; if "$@" >/dev/null 2>&1; then ok "$d"; else bad "$d"; fi; }
file_has(){ [ -f "$1" ] && grep -Eq "$2" "$1"; }
summary(){
  echo
  if [ "$FAILS" -eq 0 ]; then _c 32; echo "  النتيجة: $PASS نجح، 0 فشل. الأسبوع ده تمام ✅"; _c 0; return 0
  else _c 31; echo "  النتيجة: $PASS نجح، $FAILS فشل. راجع اللي عليه ✘ وجرّب تاني."; _c 0; return 1; fi
}
LAB_ROOT="${LAB_ROOT:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
WORK="$LAB_ROOT/work"
