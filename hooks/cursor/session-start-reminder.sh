#!/usr/bin/env bash
# sessionStart: 会话开始时注入仓库工作流提醒
set -euo pipefail

cat <<'EOF'
{
  "additional_context": "你正在 AI-native 仓库中工作。先读 AGENTS.md（不是 README）。任务完成前必须运行 ./scripts/verify.sh。Skills/Rules/依赖通过 template.config.yaml + ./scripts/customize.sh 定制。复杂任务先在 specs/active/ 写 spec。不确定时停下来问用户。"
}
EOF
exit 0
