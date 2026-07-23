# OPC Action OS

**Goals · Projects · Tasks · Reviews · Insights**

[中文](README.md) | [English](README_EN.md)

Current version: **v1.1.0**

OPC Action OS is an AI Skill for one-person companies, independent professionals, and long-term personal operators. It stores durable state in Markdown or Obsidian and connects business or personal goals, active projects, task execution, periodic reviews, and behavioral insight.

The repository remains named `personal-action-review` for installation and release compatibility. The public product name is **OPC Action OS** starting with v1.1.0.

> It is not a complete SaaS and does not replace professional project management or accounting software. The current release is a locally installed AI Skill, workflow, and template system.

## The Problem

Solo operators rarely lack tasks. They lack a reliable connection between direction and daily action:

- large goals do not become observable outcomes;
- too many projects remain active;
- captured tasks are mistaken for commitments;
- busy weeks create little verifiable movement;
- metrics, journals, and reviews remain disconnected;
- AI forgets previous commitments and recurring friction;
- one intense event becomes an unsupported personality or business conclusion.

The system creates this loop:

```mermaid
flowchart LR
    A[Direction and goals] --> B[Active projects]
    B --> C[Milestones and next actions]
    C --> D[Tasks and factual records]
    D --> E[Weekly, monthly, quarterly, annual reviews]
    E --> F[Decisions, hypotheses, Patterns]
    F --> A
```

## Two Modes

| Mode | Intended user | Difference |
|---|---|---|
| `opc` | One-person companies, founders, consultants, creators | Adds business context, active-project portfolio, and lightweight sourced metrics |
| `personal` | Personal goals and long-term life systems | Keeps goals, tasks, reviews, and insights without requiring business metrics |

## Included In v1.1.0

- Verifiable annual outcomes and deliberate non-goals
- Active-project portfolio with a default work-in-progress limit of three
- Task inbox with explicit next, scheduled, waiting, done, and dropped states
- Weekly planning with at most two priority outcomes
- Monthly, quarterly, and annual reviews across direction, projects, tasks, metrics, and capacity
- Optional OPC metrics dashboard that records sources and separates observation from causal inference
- Evidence-based hypotheses and Pattern promotion
- Local Markdown memory and an idempotent initializer
- Separate Codex and WorkBuddy packages

## Workspace

```text
review-workspace/
├── 000-system/
│   ├── opc-profile.md
│   ├── review-state.md
│   └── review-profile.md
├── goals/
├── projects/active.md
├── tasks/inbox.md
├── metrics/dashboard.md
├── journal/
└── insight/
    ├── hypotheses.md
    └── pattern/
```

## Installation

### Codex

1. Download `personal-action-review-codex-v1.1.0.zip`.
2. Extract it into the Codex Skills directory as `personal-action-review`.
3. Ask the AI to initialize either OPC or personal mode.

### WorkBuddy

1. Download `personal-action-review-workbuddy-v1.1.0.zip`.
2. Import it through WorkBuddy's skill installation or publishing interface.
3. Ask the AI to initialize either OPC or personal mode.

Both packages include an idempotent initializer:

```bash
bash scripts/init_review_system.sh /path/to/review-workspace
```

### Upgrade From v1.0.0

1. Back up the existing workspace.
2. Install the v1.1.0 Skill package.
3. Run the initializer against the existing workspace. It adds missing OPC profile, project, task, and metric files without overwriting existing records.
4. Ask the AI to read the existing state and choose `opc` or `personal` mode.

## Suggested Prompts

```text
Initialize OPC Action OS for my one-person company. Help me clarify one annual direction and no more than three active projects.
```

```text
Capture these ideas in my task inbox. Do not treat them as weekly commitments yet.
```

```text
Guide this week's review across priority outcomes, active projects, task inbox, and sourced business metrics.
```

```text
Review the last four weeks. Separate facts, inference, and unknowns, and hold immature insight as a hypothesis.
```

## Boundaries

- The current version is a local Skill and workflow system, not a finished commercial platform.
- It does not collect revenue, customer, or platform data without explicit input or authorization.
- It must not invent completed outcomes, metric values, or customer evidence.
- AI supports organization, questioning, and analysis; the human remains responsible for decisions.
- The system should become smaller when its maintenance cost exceeds the decisions it improves.

## Versioning

The project uses semantic versioning:

- `MAJOR`: incompatible structural or workflow changes
- `MINOR`: backward-compatible capabilities
- `PATCH`: fixes and documentation improvements

See [`VERSION`](VERSION), [`CHANGELOG.md`](CHANGELOG.md), and [`CHANGELOG.zh.md`](CHANGELOG.zh.md). Older packages remain available for rollback.

## License

MIT License. Anyone may use, modify, and redistribute the project while retaining the copyright and license notice.
