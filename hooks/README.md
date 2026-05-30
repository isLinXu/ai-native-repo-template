# Hooks — 运行时约束层

> Prompt 和文档是软约束；Hook 是硬约束，在 Agent 行动路径上生效。

本仓库使用 [Cursor Hooks](https://cursor.com/docs/agent/hooks) 实现运行时约束。Hook **源文件**在 `hooks/cursor/`，通过 `./scripts/install-hooks.sh` 安装到本地 `.cursor/`（已 gitignore，不提交）。

## 安装

```bash
./scripts/install-hooks.sh
# setup.sh 会自动调用
```

## 设计原则

从三个关键节点开始，不一开始就写复杂 hook：

| 类型 | 事件 | 作用 |
|------|------|------|
| **Session** | `sessionStart` | 注入仓库工作流提醒 |
| **PreToolUse** | `beforeShellExecution` | 拦截危险命令和敏感操作 |
| **PostToolUse** | `afterFileEdit` | 代码变更后提醒检查 |
| **Stop** | `stop` | Agent 结束前提醒运行验证 |

## 当前 Hooks

### 0. 会话开始提醒 (`session-start-reminder.sh`)

Agent 会话开始时注入上下文：

- 先读 `AGENTS.md`
- 任务完成前运行 `./scripts/verify.sh`
- 复杂任务先写 spec

### 1. 危险命令拦截 (`block-dangerous-commands.sh`)

拦截以下类型的 shell 命令，要求用户确认：

- `git push --force` / `git reset --hard`
- `rm -rf` 指向非临时目录
- 直接修改 `.env` 或 credentials 文件

### 2. 变更后提醒 (`after-edit-reminder.sh`)

文件编辑后向 Agent 注入上下文，提醒：

- 是否需要更新相关测试
- 是否应运行 `./scripts/verify.sh`

### 3. 结束前验证提醒 (`stop-verify-reminder.sh`)

Agent 尝试结束任务时，检查 `.verify-passed` marker：

- 30 分钟内运行过 verify
- marker 中的 commit 与当前 HEAD 一致

不满足时注入 follow-up 提醒。marker 格式：

```
timestamp=1717000000
commit=abc123...
```

## 目录说明

```
hooks/
├── README.md              # 本文档
└── cursor/                # Cursor hooks 源文件（纳入版本控制）
    ├── hooks.json
    ├── session-start-reminder.sh
    ├── block-dangerous-commands.sh
    ├── after-edit-reminder.sh
    └── stop-verify-reminder.sh

.cursor/                   # 本地安装目录（gitignore，不提交）
├── hooks.json
└── hooks/
    └── *.sh
```

## 扩展指南

添加新 hook 时：

1. 在 `hooks/cursor/` 创建脚本
2. 在 `hooks/cursor/hooks.json` 注册事件
3. 运行 `./scripts/install-hooks.sh`
4. 更新本文档说明用途

## 与其他工具

- **Claude Code Hooks**: 参考 [Claude Code 文档](https://code.claude.com/docs/en/hooks)，事件名可能不同但思路一致
- **Git pre-commit**: 可与 hooks 互补，但 hooks 覆盖 Agent 全生命周期

## Agent 须知

- Hook 拦截不是建议，是运行时约束
- 被拦截时应调整方案或请求用户确认，不要尝试绕过
- 任务完成前必须运行 `./scripts/verify.sh`
