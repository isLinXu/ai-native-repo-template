#!/usr/bin/env bash
# 将 hooks/cursor/ 安装到本地 .cursor/（不纳入版本控制）
set -euo pipefail

# shellcheck source=scripts/lib/common.sh
source "$(dirname "$0")/lib/common.sh"
ensure_in_root

SRC="${ROOT}/hooks/cursor"
DEST_HOOKS="${ROOT}/.cursor/hooks"
DEST_JSON="${ROOT}/.cursor/hooks.json"

if [[ ! -f "${SRC}/hooks.json" ]]; then
  echo "ERROR: Missing ${SRC}/hooks.json" >&2
  exit 1
fi

log_step "Installing Cursor hooks to .cursor/ ..."
mkdir -p "${DEST_HOOKS}"
cp "${SRC}/hooks.json" "${DEST_JSON}"

for script in session-start-reminder block-dangerous-commands after-edit-reminder stop-verify-reminder; do
  if [[ ! -f "${SRC}/${script}.sh" ]]; then
    echo "ERROR: Missing ${SRC}/${script}.sh" >&2
    exit 1
  fi
  cp "${SRC}/${script}.sh" "${DEST_HOOKS}/"
  chmod +x "${DEST_HOOKS}/${script}.sh"
done

log_ok "Cursor hooks installed (local only, gitignored)"
