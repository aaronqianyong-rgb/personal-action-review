# OPC Operating Model

## Contents

1. Modes and hierarchy
2. Source-of-truth files
3. Status rules
4. Request workflows
5. Integrity rules

## Modes And Hierarchy

Use `opc` mode for a one-person company or independent professional. Use `personal` mode when business metrics and commercial projects are not relevant.

Maintain this hierarchy:

```text
Direction → Outcome → Project → Milestone → Next action
                                      ↘ Evidence → Review → Insight
```

- **Outcome**: a result with observable evidence.
- **Project**: a temporary body of work that creates an outcome.
- **Milestone**: a meaningful checkpoint inside a project.
- **Task**: one concrete next action, not a vague area of responsibility.
- **Metric**: a sourced signal, not a goal or explanation.
- **Decision**: a confirmed choice with consequences.
- **Hypothesis**: an important but unproven interpretation.
- **Pattern**: a user-recognized regularity supported across time or contexts.

## Source-Of-Truth Files

| Information | Canonical location |
|---|---|
| Mode, business context, constraints | `000-system/opc-profile.md` |
| Annual direction and outcomes | `goals/annual/current.md` |
| Active project portfolio | `projects/active.md` |
| Untriaged task capture | `tasks/inbox.md` |
| Weekly commitments and results | `goals/weekly/` |
| Optional business signals | `metrics/dashboard.md` |
| Runtime status | `000-system/review-state.md` |
| Open interpretations | `insight/hypotheses.md` |
| Repeated behavioral Patterns | `insight/pattern/` |

Do not duplicate detailed evidence across several files. Link to the canonical file.

## Status Rules

Projects use: `proposed`, `active`, `waiting`, `paused`, `completed`, `stopped`.

Tasks use: `inbox`, `next`, `scheduled`, `waiting`, `done`, `dropped`.

- Keep no more than three active projects by default.
- A proposed project needs an outcome, evidence, and reason to start.
- An active project needs one milestone and one next action.
- A waiting item needs an external dependency and review date.
- A stopped or dropped item remains in history with a short reason.

## Request Workflows

### Define Or Revise A Goal

1. Clarify why it matters now.
2. Define observable evidence and timeframe.
3. Identify constraints and deliberate non-goals.
4. Link existing projects; do not create projects automatically.
5. Write only after confirmation.

### Create Or Review A Project

1. Link it to an outcome.
2. Define one observable project result.
3. Set status, milestone, next action, and review date.
4. Check active-project capacity before activating.
5. If capacity is full, ask what to pause or stop.

### Capture Or Triage Tasks

1. Capture quickly in `tasks/inbox.md`.
2. During triage, decide: next, scheduled, waiting, project idea, done, or dropped.
3. Require a verb and visible completion condition for committed tasks.
4. Do not convert every idea into a project or weekly commitment.

### Update Metrics

1. Ask for the source and period.
2. Record the value without inventing missing numbers.
3. Separate observation from causal explanation.
4. Retire metrics that do not affect decisions.
5. In personal mode, leave the dashboard unused unless requested.

### Give A Status View

Summarize:

1. current direction;
2. active projects and blockage;
3. next two priority outcomes;
4. inbox or overdue attention;
5. sourced metric movement in OPC mode;
6. open decision or next required action.

## Integrity Rules

- Never fabricate revenue, customer, delivery, or performance evidence.
- Never present a planned feature as shipped.
- Label an AI explanation as inference and offer alternatives.
- Keep personal and client-sensitive information local unless the user explicitly authorizes sharing.
- Make the system smaller when maintenance becomes larger than the decisions it improves.
