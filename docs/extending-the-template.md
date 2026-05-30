# 扩展与定制指南

本文档说明如何从模板出发，扩展为适合你项目的 AI-native 仓库。

## 六层扩展地图

| 层次 | 扩展方式 | 典型场景 |
|------|----------|----------|
| **模板配置** | [`template.config.yaml`](../template.config.yaml) + `customize.sh` | Skills、Agent Rules、PyPI 依赖 |
| `AGENTS.md` | 更新概览、命令表、阅读顺序 | 换语言栈、增删验证步骤 |
| `docs/` | 新增/更新 architecture、ADR、runbook | 新模块、新业务域 |
| `specs/` | 复制 template 到 active/ | 复杂功能、跨模块改动 |
| `prompts/` | 新增 `.md` 工作流模板 | 团队高频 AI 任务 |
| `hooks/` | 新增脚本 + 注册 hooks.json | 更严格的运行时约束 |
| `scripts/` | 新增步骤或替换 lint/test 工具 | 换框架、加集成测试 |

## 模板配置（Skills / Agents / PyPI）

通过 [`template.config.yaml`](../template.config.yaml) 声明式定制：

```bash
vim template.config.yaml
./scripts/customize.sh
pip install -r requirements-dev.txt
# 如有 runtime 依赖: pip install -r requirements.txt
```

### 添加 Skill

1. 创建 `template/skills/<name>/SKILL.md`（含 YAML frontmatter）
2. 在 config 中 `skills.enabled` 添加 `<name>`
3. 运行 `customize.sh` → 输出到 `.cursor/skills/<name>/`

### 添加 Agent Rule

1. 创建 `template/agents/rules/<name>.mdc`
2. 在 config 中 `agents.rules` 添加 `<name>`
3. 运行 `customize.sh` → 输出到 `.cursor/rules/<name>.mdc`

### 添加 PyPI 包

```yaml
python:
  runtime:
    - requests>=2.31
  dev:
    - pytest-asyncio>=0.23
```

`customize.sh` 会重新生成 `requirements.txt` 与 `requirements-dev.txt`（保留模板内置 dev 工具）。

### AGENTS.md 自动更新

以下区域由 `customize.sh` 维护（勿手动改标记）：

- `<!-- template:project-overview -->`
- `<!-- template:project-skills -->`
- `<!-- template:extra-commands -->`

## 替换技术栈

模板默认 Python + pytest + ruff + mypy。迁移到其他栈时：

1. **保留** `scripts/verify.sh` 作为统一出口（改内部调用的子脚本）
2. **更新** `requirements-dev.txt` / `package.json` / `go.mod` 等依赖文件
3. **更新** `AGENTS.md` 命令表与 `docs/conventions.md`
4. **更新** `.github/workflows/verify.yml` 安装步骤
5. **调整** `hooks/cursor/after-edit-reminder.sh` 中的文件扩展名匹配

### verify.sh 扩展模式

在 `scripts/verify.sh` 的 `run_step` 列表中添加新步骤：

```bash
run_step "Lint"       "${ROOT}/scripts/lint.sh"
run_step "Typecheck"  "${ROOT}/scripts/typecheck.sh"
run_step "Test"       "${ROOT}/scripts/test.sh"
# run_step "Integration" "${ROOT}/scripts/integration.sh"  # 按需添加
```

每个子脚本应：独立可运行、失败时非零退出、`set -euo pipefail`。

## 添加 Hook

1. 在 `hooks/cursor/` 创建脚本
2. 在 `hooks/cursor/hooks.json` 注册事件
3. 运行 `./scripts/install-hooks.sh`
3. 更新 [`hooks/README.md`](../hooks/README.md)
4. 运行 `./scripts/check-template.sh` 确认结构

常用扩展：

| 需求 | 事件 | 参考 |
|------|------|------|
| 拦截更多危险命令 | `beforeShellExecution` | `block-dangerous-commands.sh` |
| 特定文件编辑后提醒 | `afterFileEdit` + matcher | `after-edit-reminder.sh` |
| 会话级策略注入 | `sessionStart` | `session-start-reminder.sh` |
| 子代理约束 | `subagentStart` | [Cursor Hooks 文档](https://cursor.com/docs/agent/hooks) |

## 验证 Marker 机制

`verify.sh` 成功后写入 `.verify-passed`：

```
timestamp=1717000000
commit=abc123...
```

`stop` hook 检查：文件存在、30 分钟内、commit 与当前 HEAD 一致。切换分支或新 commit 后需重新 verify。

## 添加 Prompt 工作流

1. 在 `prompts/` 创建 `.md`，包含：适用场景、输入材料、输出格式、禁止事项、完成标准
2. 在 `AGENTS.md` 工作流复用表添加链接
3. 可选：在 `prompts/README.md` 索引中登记

## 添加 ADR

1. 复制 [`docs/decisions/0001-ai-native-six-layer-structure.md`](decisions/0001-ai-native-six-layer-structure.md) 格式
2. 使用递增编号：`NNNN-short-title.md`
3. 更新 [`docs/decisions/README.md`](decisions/README.md) 索引

## 模板维护

模板仓库维护者额外运行：

```bash
./scripts/check-template.sh   # 结构完整性
./scripts/clean.sh            # 清理本地缓存
./scripts/verify.sh           # 代码质量
```

详见 [`runbooks/template-maintenance.md`](runbooks/template-maintenance.md)。

## 从模板仓库移除模板专用文件

衍生项目（非模板）可安全移除：

- `scripts/check-template.sh`
- `TEMPLATE.md`
- `docs/runbooks/template-maintenance.md`
- CI 中的 `check-template` 步骤

**不要移除** `AGENTS.md`、`scripts/verify.sh`、`docs/conventions.md`、hooks 配置，除非你有等价替代。
