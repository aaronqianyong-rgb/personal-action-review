# Personal Action Review

[中文](README.md) | [English](README_EN.md)

An AI-guided personal action loop with durable storage in Markdown or Obsidian. It connects goals, journals, weekly reviews, monthly reviews, quarterly reviews, and annual reviews into one sustainable workflow.

> This is not another to-do list or a collection of review templates. It addresses a harder question: **Why do we keep failing in similar ways even when we know what to do, and how can each review change the next action?**

## The Problem It Solves

Personal goal systems often break in the same recurring loop:

- Goals are too large, so a busy week produces no deliverable outcome
- Journals accumulate but never influence goals or plans
- Reviews stop at “good” or “bad” without identifying the underlying behavior
- AI starts from zero in every conversation and lacks personal context
- Procrastination, avoidance, or constant new projects appear repeatedly without enough evidence to call them stable patterns
- A new week begins and the previous week's insight disappears

Personal Action Review connects these broken stages so that recording, reflection, insight, and action form one loop.

## Core Value

| Value | How the system creates it |
| --- | --- |
| Improve goal completion | Reduce abstract goals to verifiable minimum deliverables and explicit next actions |
| Prevent repeated failure | Look for repeated evidence across journals and review cycles instead of judging one week |
| Give AI durable context | Store confirmed goals, state, hypotheses, and patterns in long-term Markdown memory |
| Prevent unsupported AI conclusions | Separate facts, inference, and unknowns; hold insights until evidence supports promotion |
| Turn reflection into reality | End every review with trade-offs, commitments, and the next cycle's schedule |
| Preserve data ownership | Keep long-term memory in the user's own readable, editable, portable workspace |

## How It Works

```mermaid
flowchart LR
    A[Goals and commitments] --> B[Real-world action]
    B --> C[Journal facts and experience]
    C --> D[Weekly, monthly, annual review]
    D --> E[Outcomes, friction, insights]
    E --> F{Enough evidence?}
    F -->|Not yet| G[Hold as hypothesis and review later]
    F -->|Repeated evidence| H[Promote to personal pattern]
    G --> I[Adjust the next cycle]
    H --> I
    I --> A
```

AI acts as coach and recorder inside this loop, not as a judge. It reads current state and relevant history, asks one question at a time, and writes confirmed conclusions back to the appropriate files. Every review ends by turning insight into a concrete commitment.

### Six Operating Mechanisms

1. **State recovery**: read review state, previous commitments, and relevant journals before each session.
2. **Fact/inference separation**: label facts, AI inference, and unknowns explicitly.
3. **Holding mechanism**: place one-off insights in a hypothesis area with review conditions instead of labeling the person.
4. **Pattern promotion**: move behavior into the formal pattern library only after repeated cross-cycle evidence.
5. **Minimum viable delivery**: shrink oversized or repeatedly delayed goals to an output that can be exported, sent, or verified.
6. **Closed-loop writeback**: update state, patterns, and the next plan instead of merely producing a report.

## Who It Is For

- Founders, managers, and independent professionals balancing several projects and trade-offs
- People who repeatedly procrastinate, over-scope goals, or open new projects and want to understand their execution patterns
- Markdown, Obsidian, or local-file users who want AI with durable personal memory
- Long-term thinkers who want journals, goals, and periodic reviews to work as one system
- People willing to provide real evidence and validate AI insights collaboratively

It is less suitable for someone who only wants a to-do list, refuses to keep any process record, or expects AI to make personal life judgments on their behalf.

## What You Can Do With It

- Ask AI to initialize a clean personal review workspace
- Dictate a journal entry and let AI structure and save it to the correct date
- Run weekly, monthly, quarterly, or annual reviews through one-question-at-a-time coaching
- Inspect review status, previous commitments, overdue items, and the next required action
- Review multiple cycles to identify recurring friction and behavior patterns
- Write confirmed insights back to hypotheses, patterns, and the next-cycle plan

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
