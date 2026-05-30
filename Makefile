.PHONY: setup customize dev test lint format typecheck verify clean check help

help: ## 显示可用命令
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-14s\033[0m %s\n", $$1, $$2}'

setup: ## 一键初始化开发环境
	@./scripts/setup.sh

customize: ## 应用 template.config.yaml（skills/agents/依赖）
	@./scripts/customize.sh

hooks: ## 安装 Cursor hooks 到本地 .cursor/
	@./scripts/install-hooks.sh

dev: ## 运行示例应用
	@./scripts/dev.sh

test: ## 运行单元测试
	@./scripts/test.sh

lint: ## 代码风格检查
	@./scripts/lint.sh

format: ## 自动格式化
	@./scripts/format.sh

typecheck: ## 类型检查
	@./scripts/typecheck.sh

verify: ## 完整验证（提交前必跑）
	@./scripts/verify.sh

clean: ## 清理本地 cache 与临时文件
	@./scripts/clean.sh

check: ## 校验模板结构完整性
	@./scripts/check-template.sh
