#!/usr/bin/env bash
# healthcheck.sh — ping every host in a file, print a summary, exit 1 if any host is down.
set -euo pipefail

usage() { echo "usage: $0 HOSTS_FILE" >&2; exit 2; }

check_host() {
  local host="$1"
  # TODO 1: ping مرة واحدة بـ timeout ثانية واحدة، ورجّع exit code الـ ping
  #         (iputils: -c عدد المرات و -W الـ timeout بالثواني)
  return 1
}

main() {
  # TODO 2: لو مفيش argument أو الملف مش موجود → usage
  local file="${1:-}"

  local up=0 down=0
  while IFS= read -r host; do
    [[ -z "$host" || "$host" == \#* ]] && continue
    if check_host "$host"; then
      echo "UP   $host"; up=$((up + 1))
    else
      echo "DOWN $host"; down=$((down + 1))
    fi
  done < "$file"

  echo "summary: up=$up down=$down"
  # TODO 3: اخرج بـ 1 لو down أكبر من صفر، و 0 غير كده
}

main "$@"
