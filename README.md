# OPC 个人行动系统

**目标 · 项目 · 任务 · 复盘 · 洞察**

[中文版](README.md) | [English](README_EN.md)

当前版本：**v1.1.0**

这是一个面向 OPC（One Person Company，一人公司）、独立工作者和长期行动者的 AI Skill。它使用 Markdown/Obsidian 保存长期状态，把经营或个人目标、活跃项目、任务执行、周期复盘和行为洞察连接成一个可持续运行的闭环。

仓库名继续保留为 `personal-action-review`，以兼容已有安装和版本链接；对外产品名称从 v1.1.0 起使用 **OPC 个人行动系统 / OPC Action OS**。

> 它不是完整的 SaaS，也不替代专业项目管理或财务系统。当前版本是一套可以安装到 AI 工作环境中的本地 Skill、工作流和模板。

## 它解决什么问题

一个人经营业务或同时推进多个长期目标时，常见的困难不是没有任务，而是缺少连接：

- 目标很大，却没有转化为可验证成果
- 同时启动太多项目，没有明确暂停和停止
- 待办不断增加，但捕获被误认为承诺
- 每周很忙，却说不清哪些项目真正向前移动
- 数据、日记与复盘彼此分离
- AI 每次从零开始，不记得历史承诺和重复阻力
- 一次感受被过早解释成稳定性格或经营规律

OPC 个人行动系统把这些环节连接为：

```mermaid
flowchart LR
    A[方向与目标] --> B[活跃项目]
    B --> C[里程碑与下一动作]
    C --> D[任务执行与事实记录]
    D --> E[周/月/季度/年度复盘]
    E --> F[决策、假设与模式洞察]
    F --> A
```

## 两种运行模式

| 模式 | 适用对象 | 特点 |
|---|---|---|
| `opc` | 一人公司、创业者、独立顾问、内容创作者 | 增加业务背景、活跃项目和轻量经营指标 |
| `personal` | 个人成长、长期目标和生活行动系统 | 保留目标、任务、复盘和洞察，不要求经营指标 |

两种模式使用同一套证据、隐私和人类确认原则。

## v1.1.0 已包含

### 目标系统

- 年度方向与可验证成果
- 业务目标和个人目标分类
- 时间范围、证据和非目标

### 项目系统

- 活跃项目组合
- 默认最多三个进行中项目
- 里程碑、下一动作、等待、暂停、完成和停止状态

### 任务系统

- 快速任务入口
- `inbox / next / scheduled / waiting / done / dropped` 状态
- 明确区分“记录一个想法”和“承诺本周完成”

### 复盘系统

- 周、月、季度和年度复盘
- 每周最多两个优先成果
- 项目、任务、能力负荷和可选经营指标共同进入复盘

### 洞察系统

- 事实、AI 推论和未知分离
- 单次观察进入假设区
- 跨周期重复证据才晋升为正式 Pattern
- 检查反证和模式松动，避免给人贴固定标签

### 本地长期记忆

- 状态、目标、项目、任务、指标、假设和 Pattern 都保存在用户自己的工作区
- 文件可读、可编辑、可迁移
- 初始化脚本不会覆盖已有文件

## 工作区结构

初始化后会生成：

```text
review-workspace/
├── 000-system/
│   ├── opc-profile.md
│   ├── review-state.md
│   └── review-profile.md
├── goals/
│   ├── annual/
│   ├── monthly/
│   └── weekly/
├── projects/
│   └── active.md
├── tasks/
│   └── inbox.md
├── metrics/
│   └── dashboard.md
├── journal/
└── insight/
    ├── hypotheses.md
    └── pattern/
```

## 平台版本

| 版本 | 源码目录 | 用途 |
|---|---|---|
| Codex | `packages/codex/` | OpenAI Codex Skill，包含 `agents/openai.yaml` |
| WorkBuddy | `packages/workbuddy/` | WorkBuddy 市场兼容版本，包含 `agent_created: true` |

安装包可从 [`dist/`](dist/) 或 [最新 Release](https://github.com/yongge-ai/personal-action-review/releases/latest) 下载。

## 安装

### Codex

1. 下载 `personal-action-review-codex-v1.1.0.zip`。
2. 解压到 Codex Skills 目录，文件夹名保持为 `personal-action-review`。
3. 新建任务，让 AI 初始化 OPC 或个人模式。

### WorkBuddy

1. 下载 `personal-action-review-workbuddy-v1.1.0.zip`。
2. 通过 WorkBuddy 的技能安装或发布入口导入。
3. 让 AI 初始化 OPC 或个人模式。

## 初始化

两个版本均包含可重复执行且不覆盖已有文件的脚本：

```bash
bash scripts/init_review_system.sh /path/to/review-workspace
```

### 从 v1.0.0 升级

1. 备份现有工作区。
2. 安装 v1.1.0 Skill 包。
3. 对原工作区重新运行初始化脚本；脚本只补充缺失的 OPC 档案、项目、任务和指标文件，不覆盖已有记录。
4. 让 AI 读取原有状态，并选择 `opc` 或 `personal` 模式。

## 推荐提示词

```text
帮我初始化 OPC 个人行动系统。我是一人公司，先帮我澄清一个年度方向和当前最多三个活跃项目。
```

```text
把这些想法放进任务入口，先不要自动当成本周承诺。
```

```text
帮我做本周复盘：检查两个优先成果、活跃项目、任务入口和有来源的经营数据，再逐题引导我。
```

```text
回看最近四周，区分事实、推论和未知；证据不足的洞察先放入假设区。
```

## 设计边界

- 当前版本提供本地 Skill、工作流和模板，不是完整商业软件。
- 不自动获取收入、客户或平台数据，除非用户明确提供或授权数据源。
- 不虚构目标完成情况、指标和客户反馈。
- AI 支持整理、提问和分析，人对取舍与决策负责。
- 任务管理保持轻量；如果维护系统的成本超过它改善的决策，应主动简化。

## 版本升级

项目采用语义化版本：

- `MAJOR`：不兼容的结构或工作流变化
- `MINOR`：新增兼容能力
- `PATCH`：修复问题或改进文档

当前版本见 [`VERSION`](VERSION)，每次升级记录见 [`CHANGELOG.zh.md`](CHANGELOG.zh.md) 和 [`CHANGELOG.md`](CHANGELOG.md)。旧版安装包继续保留，便于回退。

## 开源许可

本项目采用 MIT License。任何人都可以使用、修改和再分发，但须保留版权声明和许可证文本。
