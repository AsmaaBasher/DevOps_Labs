#!/usr/bin/env bash
# بيتشغّل مرة واحدة بعد ما الـ codespace يتبني.
set -euo pipefail

LAB_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
echo "==> DevOps Lab root: $LAB_ROOT"

echo "==> apt packages (shellcheck, jq, tree, rsync, nano)"
sudo apt-get update -y
sudo apt-get install -y shellcheck jq tree rsync nano iputils-ping dnsutils

echo "==> Python tools venv (~/.venvs/tools): ansible, pytest, yamllint, ..."
if ! python3 -m venv "$HOME/.venvs/tools"; then
  sudo apt-get install -y python3-venv
  python3 -m venv "$HOME/.venvs/tools"
fi
"$HOME/.venvs/tools/bin/python" -m pip install --upgrade pip
"$HOME/.venvs/tools/bin/python" -m pip install ansible-core pytest yamllint pyyaml prometheus-client

echo "==> PATH + lab helper"
chmod +x "$LAB_ROOT"/bin/* "$LAB_ROOT"/labs/*/check.sh || true
MARK="# >>> devops-lab >>>"
if ! grep -q "$MARK" "$HOME/.bashrc"; then
  cat >> "$HOME/.bashrc" <<RC
$MARK
export LAB_ROOT="$LAB_ROOT"
export PATH="\$LAB_ROOT/bin:\$HOME/.venvs/tools/bin:\$PATH"
# <<< devops-lab <<<
RC
fi

echo "==> Done. افتح terminal جديد واكتب: lab doctor"
