# 模板定制资源

本目录存放**可选定制资产**。用户通过根目录 [`template.config.yaml`](../template.config.yaml) 选择启用项，由 [`scripts/customize.sh`](../scripts/customize.sh) 应用到项目中。

## 定制流程

```bash
# 1. 编辑配置
vim template.config.yaml

# 2. 应用定制（生成依赖、skills、rules、更新 AGENTS.md）
./scripts/customize.sh

# 3. 安装依赖并验证
./scripts/setup.sh
```

## 目录说明

| 目录 | 输出位置 | 用途 |
|------|----------|------|
| [`skills/`](skills/) | `.cursor/skills/` | 项目级 Agent Skills |
| [`agents/rules/`](agents/rules/) | `.cursor/rules/` | Cursor Agent 规则（`.mdc`） |
| [`agents/snippets/`](agents/snippets/) | 合并进 `AGENTS.md` | 可选文本片段参考 |

## 添加自定义 Skill

```bash
mkdir -p template/skills/my-skill
# 编写 template/skills/my-skill/SKILL.md（含 YAML frontmatter）
```

在 `template.config.yaml` 中启用：

```yaml
skills:
  enabled:
    - my-skill
```

## 添加自定义 Agent Rule

```bash
# 创建 template/agents/rules/my-rule.mdc
```

在 `template.config.yaml` 中启用：

```yaml
agents:
  rules:
    - my-rule
```

## Python 依赖

在 `template.config.yaml` 的 `python.runtime` / `python.dev` 中声明 PyPI 包：

```yaml
python:
  runtime:
    - pydantic>=2.0
  dev:
    - pytest-cov>=4.0
```

- `runtime` → 根目录 `requirements.txt`
- `dev` → 合并进 `requirements-dev.txt`（不覆盖模板内置 pytest/ruff/mypy）

## 安全说明

- 仅启用你信任的 skill 与 rule 模板
- `customize.sh` 不会从网络下载 skill，只复制本仓库 `template/` 内资源
- PyPI 包由 `pip install` 安装，请 pin 版本
