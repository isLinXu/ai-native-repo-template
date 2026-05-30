# 从 Template 创建后的定制清单

使用 GitHub **Use this template** 创建新仓库后，按此清单完成定制。

## 第一步：模板配置（推荐）

编辑 [`template.config.yaml`](template.config.yaml)，一次性定制 **Skills**、**Agent Rules**、**PyPI 依赖**：

```yaml
project:
  name: my-awesome-app
  description: 你的项目说明

python:
  runtime:
    - pydantic>=2.0
  dev:
    - pytest-cov>=4.0

skills:
  enabled:
    - project-conventions

agents:
  rules:
    - python-core
```

完整示例见 [`template.config.example.yaml`](template.config.example.yaml)。

```bash
./scripts/customize.sh   # 或 make customize
./scripts/setup.sh       # 安装依赖并验证
```

| 配置项 | 作用 | 输出 |
|--------|------|------|
| `python.runtime` | 运行时 PyPI 包 | `requirements.txt` |
| `python.dev` | 额外开发依赖 | 合并进 `requirements-dev.txt` |
| `skills.enabled` | 项目 Skills | `.cursor/skills/` |
| `agents.rules` | Cursor Agent 规则 | `.cursor/rules/` |
| `agents.agents_md` | Agent 入口文案 | `AGENTS.md` 标记区域 |

详见 [`template/README.md`](template/README.md)。

## 必做（发布前）

- [ ] 编辑 `template.config.yaml` 并运行 `./scripts/customize.sh`
- [ ] 将 README / Issue 模板中的 `YOUR_ORG` 替换为实际 GitHub 组织或用户名
- [ ] 更新 [`LICENSE`](LICENSE) 版权信息
- [ ] 运行 `./scripts/setup.sh` 确认环境正常
- [ ] 运行 `./scripts/check-template.sh` 确认结构完整

## 建议（首个迭代）

- [ ] 在 [`template/skills/`](template/skills/) 添加团队专属 skill
- [ ] 在 [`template/agents/rules/`](template/agents/rules/) 添加编码规则
- [ ] 更新 [`docs/architecture.md`](docs/architecture.md) 为你的实际模块边界
- [ ] 填充 [`docs/domain-glossary.md`](docs/domain-glossary.md) 业务词汇
- [ ] 删除或替换示例代码 `src/app/greet.py`

## 可选（按需）

- [ ] 调整 [`hooks/cursor/hooks.json`](hooks/cursor/hooks.json) 约束规则
- [ ] 在 [`prompts/`](prompts/) 添加团队高频工作流
- [ ] 移除 `scripts/check-template.sh`（非模板仓库可不需要）

## 不要删除

| 保留 | 原因 |
|------|------|
| `AGENTS.md` | Agent 入口 |
| `template.config.yaml` | 定制配置源 |
| `scripts/customize.sh` | 应用定制 |
| `scripts/verify.sh` | 确定性验证出口 |
| `hooks/` + `hooks/cursor/` | 运行时约束（源文件） |

## 扩展指南

- 定制机制：[`template/README.md`](template/README.md)
- 架构扩展：[`docs/extending-the-template.md`](docs/extending-the-template.md)
