# Changelog

## Unreleased

None.

## 1.1.0 - 2026-07-23

### Features

- Reposition the product as OPC Action OS while retaining the `personal-action-review` repository and Skill name for compatibility.
- Add `opc` and `personal` operating modes.
- Add OPC/personal profile, active-project portfolio, task inbox, and lightweight sourced-metrics templates.
- Add a direction → outcome → project → milestone → next action → review → insight operating model.
- Connect projects, tasks, and sourced metrics to weekly, monthly, quarterly, and annual reviews.
- Add capacity guardrails: three active projects by default and two weekly priority outcomes.
- Add explicit project and task status rules and separate task capture from commitment.

### Reliability And Boundaries

- Require metric sources and prohibit invented values or causal explanations.
- State that the current release is a local Skill, workflow, and template system rather than a complete SaaS.
- Preserve personal mode so existing users are not required to use OPC metrics.
- Keep the initializer idempotent and non-overwriting.

### Documentation

- Rewrite Chinese and English READMEs with product positioning, modes, workspace structure, versioning, and boundaries.
- Update Codex interface metadata and suggested prompts.

## 1.0.0 - 2026-07-22

### Features

- Add a complete AI-guided workflow for journals, goals, and weekly, monthly, quarterly, and annual reviews.
- Add evidence-based pattern tracking with a holding area for unconfirmed hypotheses.
- Add privacy-safe templates and an idempotent workspace initializer.
- Provide separate packages for Codex and WorkBuddy.

### Documentation

- Add installation, initialization, workflow, privacy, and coaching guidance.
