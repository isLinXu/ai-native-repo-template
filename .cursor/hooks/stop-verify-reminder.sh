#!/usr/bin/env bash
# Stop: Agent 结束前提醒运行验证
set -euo pipefail

# shellcheck source=scripts/lib/common.sh
source "$(dirname "$0")/../../scripts/lib/common.sh"

if verify_marker_valid; then
  exit 0
fi

cat <<EOF
{
  "followup_message": "任务完成前请运行 ./scripts/verify.sh 并确保全部通过。verify 成功后会写入 .verify-passed（含 commit 与时间戳），切换 commit 或超过 30 分钟后需重新验证。"
}
EOF
exit 0
