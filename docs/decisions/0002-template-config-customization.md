# ADR-0002: 通过 template.config.yaml 声明式定制

## 状态

已接受

## 背景

从 GitHub Template 创建仓库后，用户需要重复定制三类资产：

1. **Skills** — 项目级 Agent 能力（`.cursor/skills/`）
2. **Agent Rules** — Cursor 规则（`.cursor/rules/`）
3. **Python PyPI 依赖** — 运行时与开发依赖

若分散在多处手动编辑，容易遗漏、不一致，且 Agent 难以发现定制入口。

## 决策

引入 **`template.config.yaml`** 作为单一配置源，由 **`scripts/customize.sh`** 生成：

| 配置项 | 输出 |
|--------|------|
| `python.runtime` | `requirements.txt` |
| `python.dev` | 合并进 `requirements-dev.txt` |
| `skills.enabled` | 复制 `template/skills/` → `.cursor/skills/` |
| `agents.rules` | 复制 `template/agents/rules/` → `.cursor/rules/` |
| `agents.agents_md` | 更新 `AGENTS.md` 标记区域 |

定制资源存放在 `template/`，不直接从网络拉取 skill，保证可审计。

## 理由

- **声明式**：一处配置，多处生成，减少人为遗漏
- **可版本管理**：config 与 skill/rule 模板同仓库演进
- **Agent 友好**：`AGENTS.md` 自动列出已启用 skills 与 rules
- **与六层结构兼容**：`template/` 属于模板层，不污染 `docs/` 长期上下文

## 后果

- 新增 `customize.sh` 与 PyYAML 依赖
- `AGENTS.md` 部分区域由 marker 维护，手动编辑会被下次 customize 覆盖
- 衍生项目应保留 `template.config.yaml` 作为定制源

## 参考

- [`template/README.md`](../../template/README.md)
- [`docs/extending-the-template.md`](../extending-the-template.md)
