# AGENTS.md

> **Agent 入口文档** — README 面向人类，本文档面向 AI Agent。

## 速查

| 项目 | 值 |
|------|-----|
| 类型 | AI-native 仓库模板（Python 示例） |
| 验证命令 | `./scripts/verify.sh`（**任务完成前必跑**） |
| 编码规范 | [`docs/conventions.md`](docs/conventions.md) |
| 架构说明 | [`docs/architecture.md`](docs/architecture.md) |
| 不确定时 | **停下来问用户**，不要猜测 |

## 项目概览

<!-- template:project-overview:start -->
这是 **AI-native 仓库模板**，演示六层协作结构：

```
AGENTS.md → docs/ → specs/ → prompts/ → hooks/ → scripts/tests/
```

示例代码为最小 Python 模块（`src/app/greet.py`），便于快速验证模板可用性。
从 Template 派生新项目时，请编辑本文件并重新运行 `./scripts/customize.sh`。
<!-- template:project-overview:end -->

定制项目：编辑 [`template.config.yaml`](template.config.yaml) 后运行 `./scripts/customize.sh`。

## 阅读顺序

遇到不确定的问题时，按以下顺序查找上下文：

1. **本文档** — 工作方式与验证命令
2. [`docs/architecture.md`](docs/architecture.md) — 模块边界与数据流
3. [`docs/conventions.md`](docs/conventions.md) — 命名、错误处理、测试风格
4. [`docs/domain-glossary.md`](docs/domain-glossary.md) — 业务词汇
5. [`docs/decisions/`](docs/decisions/) — 架构决策记录（ADR）
6. [`docs/runbooks/`](docs/runbooks/) — 本地开发、部署、排障
7. [`specs/active/`](specs/active/) — 进行中的复杂任务规格

## 常用命令

| 目的 | 命令 |
|------|------|
| **应用模板定制** | `./scripts/customize.sh` |
| 初始化环境 | `./scripts/setup.sh` |
| 本地开发 | `./scripts/dev.sh` |
| 运行测试 | `./scripts/test.sh` |
| 代码检查 | `./scripts/lint.sh` |
| 自动格式化 | `./scripts/format.sh` |
| 类型检查 | `./scripts/typecheck.sh` |
| **完整验证** | `./scripts/verify.sh` |
| 清理缓存 | `./scripts/clean.sh` |
| 结构检查 | `./scripts/check-template.sh` |

> `verify.sh` 是确定性出口。不要以「应该可以」代替验证。
>
> 从模板定制项目见 [`TEMPLATE.md`](TEMPLATE.md)；扩展各层见 [`docs/extending-the-template.md`](docs/extending-the-template.md)。

## 修改原则

- **最小改动** — 只改与任务相关的文件
- **遵循约定** — 见 `docs/conventions.md`
- **复杂任务先写 spec** — 多文件/多模块时在 `specs/active/` 创建规格
- **高频流程用 prompt** — 沉淀到 `prompts/`
- **改完必验证** — 运行 `./scripts/verify.sh`

## 禁止事项

- 不要修改 `.env`、密钥、凭证文件
- 不要 `git push --force` 到 main/master（除非用户明确要求）
- 不要跳过 hooks 或验证（`--no-verify` 等）
- 不要无 spec 做大规模架构变更
- 不要提交含密钥或敏感信息的文件

## 不确定时

| 情况 | 行动 |
|------|------|
| 业务规则不清楚 | 查 `docs/domain-glossary.md` → 仍不清楚则**问用户** |
| 架构决策有歧义 | 查 `docs/decisions/` → 无 ADR 则**问用户** |
| 验证失败 | 修复问题，不要绕过 |
| 任务范围过大 | 在 `specs/active/` 写 spec，拆分子任务 |

## 工作流复用

| Prompt | 场景 |
|--------|------|
| [`prompts/code-review.md`](prompts/code-review.md) | 代码审查 |
| [`prompts/bug-investigation.md`](prompts/bug-investigation.md) | Bug 排查 |
| [`prompts/refactor-plan.md`](prompts/refactor-plan.md) | 重构计划 |
| [`prompts/migration-plan.md`](prompts/migration-plan.md) | 迁移计划 |
| [`prompts/release-notes.md`](prompts/release-notes.md) | Release Notes |

## 项目 Skills

<!-- template:project-skills:start -->
（未启用项目 skill — 在 `template.config.yaml` 的 `skills.enabled` 中配置）
<!-- template:project-skills:end -->

Skills 源文件位于 [`template/skills/`](template/skills/)，由 `customize.sh` 安装到本地 `.cursor/skills/`（gitignore）。

## 项目 Agent Rules

Cursor 规则由 `template.config.yaml` 的 `agents.rules` 生成，输出到本地 `.cursor/rules/`（gitignore）。

## 扩展命令

<!-- template:extra-commands:start -->
（无额外命令 — 可在 `template.config.yaml` 的 `agents.agents_md.extra_commands` 中添加）
<!-- template:extra-commands:end -->

## 运行时约束

Cursor hooks 在关键节点施加硬约束，详见 [`hooks/README.md`](hooks/README.md)：

| 事件 | 作用 |
|------|------|
| `beforeShellExecution` | 拦截危险 shell 命令 |
| `afterFileEdit` | 代码变更后提醒检查 |
| `stop` | 任务结束前提醒运行验证 |
| `sessionStart` | 注入仓库工作流提醒 |

Hook 拦截不是建议，是运行时约束。被拦截时应调整方案或请求用户确认。
