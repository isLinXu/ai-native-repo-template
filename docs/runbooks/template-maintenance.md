# 模板维护 Runbook

面向 **ai-native-repo-template 维护者**，非从模板派生的普通项目。

## 日常维护

```bash
./scripts/clean.sh            # 清理本地 cache（提交前建议跑）
./scripts/check-template.sh   # 结构完整性
./scripts/verify.sh           # 代码质量
```

## 发布检查清单

- [ ] `./scripts/check-template.sh` 通过
- [ ] `./scripts/verify.sh` 通过
- [ ] CI（Python 3.10 + 3.12）绿灯
- [ ] 无 cache / `.verify-passed` 被 git 跟踪
- [ ] README 示例与文档链接有效
- [ ] `YOUR_ORG` 占位符已在发布说明中提醒替换

## 添加新模板文件时

1. 更新 `scripts/check-template.sh` 中的 `require_path` / `require_executable`
2. 更新 `docs/extending-the-template.md`（如影响扩展方式）
3. 更新 `AGENTS.md` 或 `README.md`（如影响 Agent/人类入口）
4. 运行 `./scripts/check-template.sh`

## 临时文件政策

| 路径 | 处理方式 |
|------|----------|
| `.pytest_cache/` | gitignore，`./scripts/clean.sh` 清理 |
| `.mypy_cache/` | 同上 |
| `.ruff_cache/` | 同上 |
| `__pycache__/` | 同上 |
| `.verify-passed` | gitignore，verify 运行时生成 |
| `.venv/` | gitignore，setup 时创建 |

`check-template.sh` 会检测是否有 cache 文件被误提交。

## 版本与依赖

- Python 依赖：`requirements-dev.txt` + Dependabot
- 项目元数据：`pyproject.toml`
- 测试配置：仅 `pyproject.toml`（不要重复 `pytest.ini`）
