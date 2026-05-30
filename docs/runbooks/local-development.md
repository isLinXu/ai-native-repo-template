# 本地开发 Runbook

## 前置条件

- Python 3.10+
- Git
- 可选：Make（`make verify` 等快捷命令）

## 一键初始化（推荐）

```bash
./scripts/setup.sh
# 或
make setup
```

setup 会自动：创建 `.venv` → 安装依赖 → 赋予脚本权限 → 运行 verify。

## 手动设置

```bash
python3 -m venv .venv
source .venv/bin/activate   # Windows: .venv\Scripts\activate
pip install -r requirements-dev.txt
chmod +x scripts/*.sh
./scripts/verify.sh
```

## 常用操作

| 命令 | Make 等价 | 说明 |
|------|-----------|------|
| `./scripts/dev.sh` | `make dev` | 运行示例应用 |
| `./scripts/test.sh` | `make test` | 运行测试 |
| `./scripts/lint.sh` | `make lint` | 代码检查 |
| `./scripts/format.sh` | `make format` | 自动格式化 |
| `./scripts/typecheck.sh` | `make typecheck` | 类型检查 |
| `./scripts/verify.sh` | `make verify` | **完整验证** |
| `./scripts/clean.sh` | `make clean` | 清理 cache 与临时文件 |
| `./scripts/check-template.sh` | `make check` | 模板结构检查 |

## 排障

| 问题 | 排查 |
|------|------|
| `pytest: command not found` | `pip install -r requirements-dev.txt` 或 `./scripts/setup.sh` |
| `Permission denied` on scripts | `chmod +x scripts/*.sh` |
| 测试失败 | 读失败输出，修复后重跑 `./scripts/verify.sh` |
| hooks 不生效 | 运行 `./scripts/install-hooks.sh`，确认 `.cursor/hooks.json` 已生成，必要时重启 Cursor |
| ruff/mypy 跳过 | 确认已安装 dev 依赖：`pip install -r requirements-dev.txt` |

## Agent 注意事项

- 修改代码后必须跑 `./scripts/verify.sh`
- 不要手动修改 hook 逻辑，除非任务明确要求
- 环境问题时参考本文档，不要猜测命令
