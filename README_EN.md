# Personal Action Review

[中文](README.md) | [English](README_EN.md)

An AI-guided personal action loop with durable storage in Markdown or Obsidian. It connects goals, journals, weekly reviews, monthly reviews, quarterly reviews, and annual reviews into one sustainable workflow. The aim is not to record more. It is to turn reflection into the next action.

## Core Capabilities

- Reduce oversized goals to verifiable minimum deliverables
- Capture facts, experiences, decisions, and unfinished work in journals
- Identify outcomes, friction, and recurring patterns through periodic reviews
- Separate facts, AI inference, and unknowns to prevent overinterpretation
- Hold immature insights as hypotheses until repeated evidence supports promotion
- Let AI guide, question, read, and record while Markdown/Obsidian provides durable storage

## Platform Packages

| Package | Source | Use |
| --- | --- | --- |
| Codex | `packages/codex/` | OpenAI Codex skill package with `agents/openai.yaml` |
| WorkBuddy | `packages/workbuddy/` | WorkBuddy-compatible package with `agent_created: true` |

Ready-to-install packages are available in [`dist/`](dist/) and on the [latest Release](https://github.com/aaronqianyong-rgb/personal-action-review/releases/latest).

## Installation

### Codex

1. Download `personal-action-review-codex-v1.0.0.zip`.
2. Extract it into the Codex Skills directory as `personal-action-review`.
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

The generated workspace includes journals, periodic reviews, goals, patterns, hypotheses, identity, and review-state files.

## Suggested Prompts

```text
Initialize a personal action review system for me.
```

```text
Let's write today's journal.
```

```text
Guide me through this week's review. Read this week's journals and last week's commitments first, then ask one question at a time.
```

```text
Review the last four weeks and identify recurring patterns supported by evidence. Hold immature insights as hypotheses.
```

## Design Principles

- **Action first**: every review must end with a concrete next action.
- **Evidence before labels**: recurring patterns require repeated factual support.
- **Minimum viable delivery**: reduce oversized goals to observable outputs.
- **Human confirmation**: AI must never silently rewrite identity-level conclusions.
- **Privacy by default**: public packages contain no personal journals, goals, or private examples.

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

This project is licensed under the MIT License. Anyone may use, modify, and redistribute it while retaining the copyright and license notice.
