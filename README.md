# Personal Action Review

个人行动复盘系统是一套由 AI 教练引导、Markdown 文件沉淀的个人行动闭环。它把目标、日记、周复盘、月复盘和年复盘连成一套可持续运行的工作流，重点不是记录更多，而是让洞察进入下一次行动。

## What It Does

- 把目标拆成可验证的最小交付物
- 用日记保存事实、体验与未完成事项
- 在周、月、年复盘中识别结果、阻力和重复模式
- 区分事实、推论与未知，避免 AI 过度解读
- 让模式洞察先进入假设区，经过多次证据后再沉淀
- 由 AI 负责引导、追问、读取和记录，由 Markdown/Obsidian 负责长期存储

## Packages

| Package | Path | Use |
| --- | --- | --- |
| Codex | `packages/codex/` | OpenAI Codex skill package, including `agents/openai.yaml` |
| WorkBuddy | `packages/workbuddy/` | WorkBuddy-compatible package with `agent_created: true` |

Ready-to-install ZIP files are available in `dist/` and on the GitHub Releases page.

## Install

### Codex

1. Download `personal-action-review-codex-v1.0.0.zip`.
2. Extract it as `personal-action-review` under the Codex skills directory.
3. Start a new task and ask the AI to initialize or run the personal action review workflow.

### WorkBuddy

1. Download `personal-action-review-workbuddy-v1.0.0.zip`.
2. Import the ZIP through WorkBuddy's skill installation or publishing interface.
3. Ask the AI to initialize or run the personal action review workflow.

## Initialize A Review Workspace

Both packages include an idempotent initializer. It creates missing folders and templates without overwriting existing files:

```bash
bash scripts/init_review_system.sh /path/to/review-workspace
```

The generated workspace contains journals, periodic reviews, goals, patterns, hypotheses, identity, and review-state files.

## Suggested Prompts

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

## Design Principles

- Action first: reviews must end in a concrete next action.
- Evidence before labels: patterns require repeated evidence.
- Minimum viable delivery: reduce oversized goals to an observable output.
- Human confirmation: identity-level conclusions are never silently rewritten.
- Privacy by default: the public package contains no personal journals or private examples.

## Repository Structure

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

## License

MIT License. Anyone may use, modify, and redistribute the project while retaining the copyright and license notice.
