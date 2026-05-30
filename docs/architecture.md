# 架构说明

## 概述

本仓库是一个 **AI-native 模板项目**，核心目标是演示 Agent 与人协作的六层结构，而非交付复杂业务系统。

## 模块边界

```mermaid
flowchart TB
  subgraph src["src/"]
    app["app/<br/>业务逻辑"]
  end
  subgraph support["支撑层"]
    tests["tests/<br/>单元测试"]
    scripts["scripts/<br/>验证脚本"]
  end
  subgraph context["上下文层"]
    docs["docs/<br/>长期文档"]
    specs["specs/<br/>任务规格"]
    prompts["prompts/<br/>工作流模板"]
    hooks["hooks/<br/>运行时约束"]
  end
  subgraph template["定制层"]
    tcfg["template.config.yaml"]
    tdir["template/<br/>skills + rules"]
  end

  tcfg --> tdir
  tdir -.->|"customize.sh"| hooks

  app --> tests
  tests --> scripts
  docs -.-> app
  specs -.-> app
  hooks -.-> scripts
```

```
src/
└── app/
    ├── __init__.py      # 包入口，导出公共 API
    └── greet.py         # 示例业务逻辑（greet 函数）
```

| 模块 | 职责 | 不应包含 |
|------|------|----------|
| `src/app/` | 应用逻辑与公共 API | CLI、配置、I/O 细节 |
| `tests/` | 单元测试 | 业务实现 |
| `scripts/` | 开发/验证脚本 | 业务逻辑 |
| `docs/` | 长期上下文 | 代码 |
| `specs/` | 任务规格 | 实现代码 |
| `prompts/` | AI 工作流模板 | 运行时逻辑 |
| `hooks/` | 约束层文档与配置 | 业务逻辑 |
| `template/` | Skills/Rules 模板与定制资源 | 运行时逻辑 |
| `template.config.yaml` | 声明式定制配置 | 业务逻辑 |

## 定制层数据流

```
template.config.yaml（用户配置）
    ↓
scripts/customize.sh
    ↓
├── requirements.txt / requirements-dev.txt（PyPI）
├── .cursor/skills/（项目 Skills）
├── .cursor/rules/（Agent Rules）
└── AGENTS.md 标记区域（项目概览、skills 索引）
```

## 业务数据流

```
用户/Agent 输入
    ↓
src/app/greet.py（业务逻辑）
    ↓
tests/test_greet.py（验证）
    ↓
scripts/verify.sh（确定性出口）
```

## 扩展指南

从模板创建真实项目时，建议按以下方式扩展：

1. 在 `src/` 下按领域划分子包（如 `src/billing/`、`src/auth/`）
2. 在 `docs/architecture.md` 更新模块图与边界说明
3. 重大架构变更在 `docs/decisions/` 写 ADR
4. 跨模块改动先在 `specs/active/` 写 spec

## 依赖关系

- **运行时依赖**：无（标准库即可运行示例）
- **开发依赖**：Python 3.10+、`pytest`（见 `requirements-dev.txt`）
