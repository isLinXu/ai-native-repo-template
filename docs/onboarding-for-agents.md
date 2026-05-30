# Agent 上手指南

本文档帮助新进入本仓库的 Agent 快速建立正确的工作模型。

## 5 分钟上手

| 步骤 | 行动 | 预计时间 |
|:----:|------|:--------:|
| 0 | （新项目）编辑 `template.config.yaml` → `./scripts/customize.sh` | 3 min |
| 1 | 读 [`AGENTS.md`](../AGENTS.md) — 命令、原则、禁止事项 | 2 min |
| 2 | 浏览 [`architecture.md`](architecture.md) + [`conventions.md`](conventions.md) | 2 min |
| 3 | 了解 [`hooks/README.md`](../hooks/README.md) — 运行时约束 | 1 min |
| 4 | 运行 `./scripts/setup.sh` 或 `./scripts/install-hooks.sh` + `./scripts/verify.sh` | 1 min |

## 协作闭环

```mermaid
flowchart LR
  A["① 读入口<br/>AGENTS.md"] --> B["② 补上下文<br/>docs/"]
  B --> C["③ 写规格<br/>specs/"]
  C --> D["④ 复用流程<br/>prompts/"]
  D --> E["⑤ 改代码<br/>src/"]
  E --> F["⑥ 跑验证<br/>scripts/"]
  F --> A
```

> 步骤 ③④ 仅在复杂/高频任务时需要，小改动可跳过。

## 常见场景

### 从 Template 派生新项目

1. 复制 [`template.config.example.yaml`](../template.config.example.yaml) 为参考
2. 编辑 [`template.config.yaml`](../template.config.yaml)（skills / agents / PyPI）
3. 运行 `./scripts/customize.sh` → `./scripts/setup.sh`
4. 继续常规协作闭环

### 小改动（单文件、逻辑清晰）

```
AGENTS.md → 相关 docs/ → 改代码 → ./scripts/verify.sh
```

### 复杂任务（多文件、架构边界）

1. 复制 [`specs/templates/spec-template.md`](../specs/templates/spec-template.md) 到 `specs/active/`
2. 参考 [`specs/templates/example-spec.md`](../specs/templates/example-spec.md) 了解填写方式
3. 与用户确认 spec（如有歧义）
4. 按 spec 实现
5. 运行 `./scripts/verify.sh`
6. 完成后将 spec 移至 `specs/archived/`

### 代码审查 / Bug 排查

1. 打开 `prompts/` 中对应模板
2. 按模板要求的输入/输出格式执行
3. 结果写入 PR 评论或 issue

## 不要做的事

| ❌ 不要 | ✅ 应该 |
|--------|--------|
| 跳过 `verify.sh` | 任务完成前必跑验证 |
| 把所有知识塞进 `AGENTS.md` | 用 `docs/` 分层存放 |
| 复杂方案只留在聊天里 | 用 `specs/` 沉淀 |
| 忽视 hooks 拦截 | 调整方案或请求用户确认 |
| 不确定时继续猜测 | 停下来问用户 |

## 进一步阅读

- [文档索引](README.md)
- [扩展与定制指南](extending-the-template.md)
- [模板定制资源](../template/README.md)
- [领域词汇表](domain-glossary.md)
- [本地开发 Runbook](runbooks/local-development.md)
