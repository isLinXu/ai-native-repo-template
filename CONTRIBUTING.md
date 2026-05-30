# 贡献指南

感谢你对 AI-native 仓库模板的关注。本指南面向**人类维护者**；AI Agent 请读 [`AGENTS.md`](AGENTS.md)。

## 开发环境

```bash
./scripts/setup.sh          # 推荐：一键初始化
# 或
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements-dev.txt
```

## 工作流程

1. 从 main 创建分支
2. 做改动（遵循 [`docs/conventions.md`](docs/conventions.md)）
3. 运行 `./scripts/verify.sh` 并确保通过
4. 提交 PR

## 提交规范

- 提交信息用完整句子，说明「为什么」
- 格式：`<type>: <summary>`（如 `feat:`、`fix:`、`docs:`）
- 不要提交密钥、`.env` 或本地缓存文件

## 文档改动

| 改动类型 | 需要更新 |
|----------|----------|
| 新增目录/模块 | `docs/architecture.md` + `AGENTS.md` 阅读顺序 |
| 编码规范变更 | `docs/conventions.md` |
| 新增 hook | `hooks/README.md` + `hooks/cursor/hooks.json` |
| 新增脚本 | `AGENTS.md` 命令表 + `docs/runbooks/local-development.md` |
| 架构决策 | `docs/decisions/` 新增 ADR |

## PR Checklist

- [ ] `./scripts/verify.sh` 通过
- [ ] 相关文档已同步更新
- [ ] 无密钥或敏感信息
- [ ] 改动范围与 PR 描述一致

## 模板维护者须知

发布为 GitHub Template 前：

1. Settings → 勾选 **Template repository**
2. 确认 CI 绿灯
3. 确认 `./scripts/check-template.sh` 无 blocking 失败
