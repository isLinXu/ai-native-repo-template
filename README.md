# AI-Native Repository Template

<p align="center">
  <strong>让 AI Agent 看得懂、改得动、验得过</strong>
</p>

<p align="center">
  <a href="https://github.com/new?template_name=ai-native-repo-template&template_owner=isLinXu">
    <img src="https://img.shields.io/badge/Use%20this%20template-2ea44f?style=for-the-badge" alt="Use this template">
  </a>
  <img src="https://img.shields.io/badge/Python-3.10+-3776AB?style=flat-square&logo=python&logoColor=white" alt="Python 3.10+">
  <img src="https://img.shields.io/badge/License-MIT-blue?style=flat-square" alt="MIT License">
  <img src="https://img.shields.io/badge/CI-verify.yml-2088FF?style=flat-square&logo=githubactions&logoColor=white" alt="CI">
</p>

<p align="center">
  <a href="AGENTS.md">AGENTS.md</a> ·
  <a href="docs/onboarding-for-agents.md">Agent 上手</a> ·
  <a href="CONTRIBUTING.md">贡献指南</a> ·
  <a href="https://mp.weixin.qq.com/s/M39SqlxA_AXuJW2UfXZIBw">原文方法论</a>
</p>

---

AI-native 仓库不是「多放几个 Prompt」，而是把**隐性工程上下文**变成 Agent 能稳定读取的资产。

## 六层结构

![六层结构](docs/images/six-layer-structure.png)

```mermaid
flowchart TB
  subgraph layers[" "]
    direction TB
    L1["🚪 入口层 · AGENTS.md"]
    L2["📚 上下文层 · docs/"]
    L3["📋 规格层 · specs/"]
    L4["🔄 复用层 · prompts/"]
    L5["🔒 约束层 · hooks/"]
    L6["✅ 验证层 · scripts/ + tests/"]
    L1 --> L2 --> L3 --> L4 --> L5 --> L6
  end
```

| 层次 | 目录 | Agent 的核心问题 |
|:----:|:-----|:----------------|
| 入口 | [`AGENTS.md`](AGENTS.md) | 我是谁？先读哪里？怎么验证？ |
| 上下文 | [`docs/`](docs/) | 为什么这样设计？术语什么意思？ |
| 规格 | [`specs/`](specs/) | 复杂任务的设计依据在哪里？ |
| 复用 | [`prompts/`](prompts/) | 高频工作流怎么标准化？ |
| 约束 | [`hooks/`](hooks/) | 哪些规则在运行时强制执行？ |
| 验证 | [`scripts/`](scripts/) | 怎么证明改动是对的？ |

> **上下文解释方向，hooks 约束行动，scripts/tests 给出验证出口。**

## 协作闭环

![协作闭环](docs/images/collaboration-loop.png)

```mermaid
flowchart LR
  A["读入口"] --> B["补上下文"]
  B --> C["写规格"]
  C --> D["复用流程"]
  D --> E["改代码"]
  E --> F["跑验证"]
  F --> A

  style A fill:#dbeafe
  style B fill:#dcfce7
  style C fill:#fef9c3
  style D fill:#f3e8ff
  style E fill:#fce7f3
  style F fill:#fee2e2
```

**目标：少猜测、多沉淀、可复用、能验证。**

## 快速开始

### 从 Template 创建（推荐）

```bash
# 1. GitHub 点击 "Use this template" 创建新仓库
# 2. 编辑 template.config.yaml（skills / agents / PyPI 依赖）
# 3. 一键初始化
git clone <your-new-repo-url> && cd <your-new-repo>
./scripts/setup.sh
```

**模板配置**（[`template.config.yaml`](template.config.yaml)）支持定制：

| 配置 | 说明 |
|------|------|
| `python.runtime` / `python.dev` | PyPI 运行时与开发依赖 |
| `skills.enabled` | 安装到 `.cursor/skills/` |
| `agents.rules` | 安装到 `.cursor/rules/` |

详见 [`template/README.md`](template/README.md) 与 [`template.config.example.yaml`](template.config.example.yaml)。

```bash
./scripts/customize.sh   # 仅应用配置，不安装依赖
```

`setup.sh` 会自动：创建虚拟环境 → 安装依赖 → 赋予脚本权限 → 运行完整验证。

### 手动初始化

```bash
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements-dev.txt
chmod +x scripts/*.sh
./scripts/verify.sh
```

### 常用命令

| 命令 | 说明 |
|------|------|
| `./scripts/customize.sh` | 应用 template.config.yaml（skills/agents/依赖） |
| `./scripts/setup.sh` | 一键初始化（含 customize） |
| `./scripts/dev.sh` | 运行示例应用 |
| `./scripts/test.sh` | 运行单元测试 |
| `./scripts/lint.sh` | 代码风格检查 |
| `./scripts/format.sh` | 自动格式化 |
| `./scripts/typecheck.sh` | 类型检查 |
| `./scripts/verify.sh` | **完整验证（提交前必跑）** |
| `./scripts/clean.sh` | 清理本地 cache 与临时文件 |
| `./scripts/check-template.sh` | 校验模板结构完整性 |

也支持 Make：`make setup` / `make verify` / `make clean` / `make help`

> 从 Template 创建后，请阅读 [`TEMPLATE.md`](TEMPLATE.md) 完成定制。

## 目录结构

<details>
<summary>展开完整目录树</summary>

```
repo/
├── AGENTS.md              # Agent 入口（Agent 读这个，不是 README）
├── README.md              # 人类入口
├── CONTRIBUTING.md        # 贡献指南
├── TEMPLATE.md            # 从 Template 创建后的定制清单
├── template.config.yaml   # Skills / Agents / PyPI 定制配置
├── template/              # 定制资源（skills、rules 模板）
├── docs/                  # 长期上下文
│   ├── README.md          # 文档索引
│   ├── architecture.md
│   ├── conventions.md
│   ├── domain-glossary.md
│   ├── onboarding-for-agents.md
│   ├── decisions/         # ADR
│   ├── runbooks/
│   └── images/
├── specs/                 # 任务规格
│   ├── templates/
│   ├── active/
│   └── archived/
├── prompts/               # 可复用 AI 工作流
├── hooks/                 # 约束层说明
├── .cursor/               # Cursor hooks 配置
├── scripts/               # 验证脚本
│   └── lib/common.sh      # 共享工具
├── src/                   # 源代码
└── tests/                 # 测试
```

</details>

## 给谁读什么

| 读者 | 从这里开始 |
|------|-----------|
| **AI Agent** | [`AGENTS.md`](AGENTS.md) |
| **新加入的开发者** | [`docs/onboarding-for-agents.md`](docs/onboarding-for-agents.md) |
| **架构/设计问题** | [`docs/architecture.md`](docs/architecture.md) + [`docs/decisions/`](docs/decisions/) |
| **编码规范** | [`docs/conventions.md`](docs/conventions.md) |
| **本地环境问题** | [`docs/runbooks/local-development.md`](docs/runbooks/local-development.md) |

## 已有项目迁移

按推荐顺序逐步引入，**不要一次性堆满目录**：

1. 写简短的 [`AGENTS.md`](AGENTS.md)
2. 补 [`docs/architecture.md`](docs/architecture.md) + [`docs/conventions.md`](docs/conventions.md)
3. 收拢验证到 [`scripts/verify.sh`](scripts/verify.sh)
4. 添加关键 [hooks](hooks/README.md)
5. 复杂任务 → [`specs/active/`](specs/active/)
6. 高频 Prompt → [`prompts/`](prompts/)

## 发布为 GitHub Template

仓库维护者：

1. **Settings** → 勾选 **Template repository**
2. 将 README 中 `YOUR_ORG` 替换为实际 GitHub 用户名或组织
3. 确认 [CI](.github/workflows/verify.yml) 在 main 分支通过

## 参考资料

| 资源 | 链接 |
|------|------|
| 方法论原文 | [微信公众号文章](https://mp.weixin.qq.com/s/M39SqlxA_AXuJW2UfXZIBw) |
| AGENTS.md 开放格式 | [agents.md](https://agents.md) |
| Cursor Hooks | [文档](https://cursor.com/docs/agent/hooks) |
| Claude Code Hooks | [文档](https://code.claude.com/docs/en/hooks) |

## License

[MIT](LICENSE)
