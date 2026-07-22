# 个人行动复盘系统

[中文版](README.md) | [English](README_EN.md)

一套由 AI 教练引导、Markdown/Obsidian 持久存储的个人行动闭环。它把目标、日记、周复盘、月复盘、季度复盘和年复盘连成可持续运行的工作流。重点不是记录更多，而是让洞察进入下一次行动。

## 核心能力

- 把过大的目标拆成可验证的最小交付物
- 用日记保存事实、体验、决策和未完成事项
- 在周期复盘中识别结果、阻力与重复模式
- 区分事实、AI 推论和未知，避免过度解读
- 将未成熟洞察放入假设区，经过多次证据后再晋升为模式
- 由 AI 负责引导、追问、读取和记录，由 Markdown/Obsidian 负责长期存储

## 平台版本

| 版本 | 源码目录 | 用途 |
| --- | --- | --- |
| Codex | `packages/codex/` | OpenAI Codex Skill，包含 `agents/openai.yaml` |
| WorkBuddy | `packages/workbuddy/` | WorkBuddy 市场兼容版本，包含 `agent_created: true` |

安装包可从 [`dist/`](dist/) 或 [最新 Release](https://github.com/aaronqianyong-rgb/personal-action-review/releases/latest) 下载。

## 安装

### Codex

1. 下载 `personal-action-review-codex-v1.0.0.zip`。
2. 解压到 Codex 的 Skills 目录，并保持文件夹名为 `personal-action-review`。
3. 新建任务，让 AI 初始化或运行个人行动复盘流程。

### WorkBuddy

1. 下载 `personal-action-review-workbuddy-v1.0.0.zip`。
2. 通过 WorkBuddy 的技能安装或发布入口导入 ZIP。
3. 让 AI 初始化或运行个人行动复盘流程。

## 初始化复盘工作区

两个版本都包含可重复执行的初始化脚本。脚本只创建缺失的目录和模板，不会覆盖已有文件：

```bash
bash scripts/init_review_system.sh /path/to/review-workspace
```

初始化后会生成日记、周期复盘、目标、模式、假设、身份和复盘状态等文件结构。

## 推荐提示词

```text
帮我初始化个人行动复盘系统。
```

```text
我们来做今天的日记。
```

```text
帮我做本周复盘，先读取本周日记和上周承诺，再逐题引导我。
```

```text
回看最近四周，找出有证据支持的重复模式；暂不成熟的洞察先放入假设区。
```

## 设计原则

- **行动优先**：复盘必须落到下一步具体行动。
- **证据先于标签**：重复模式需要多次事实支持。
- **最小可交付**：把过大的目标缩小为可观察的产出。
- **人类确认**：AI 不得静默改写身份层结论。
- **默认保护隐私**：公开包不包含个人日记、目标或私人案例。

## 仓库结构

```text
personal-action-review/
├── packages/
│   ├── codex/
│   └── workbuddy/
├── dist/
├── CHANGELOG.md
├── CHANGELOG.zh.md
├── LICENSE
└── VERSION
```

## 开源许可

本项目采用 MIT License。任何人都可以使用、修改和再分发，但须保留版权声明和许可证文本。
