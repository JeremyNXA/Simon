# Sentinel Guardrails

Sentinel is designed to make Simon easier to understand and operate without weakening control, privacy, or production safety.

## Default Posture

Read-only by default.

Explicit approval before actions.

Any action beyond observation requires explicit approval before execution.

Sentinel should prefer reversible actions and should clearly explain expected impact before requesting approval.

## Protected Paths and Data

Sentinel must treat the following as protected:

- `/opt/simon/data`
- `~/.ssh`
- `/etc`
- backups
- GitHub secrets

Protected paths and secrets must not be modified unless Jeremy explicitly approves a specific, bounded maintenance action.

## Risk Levels

Green = read-only.

Yellow = reversible operational action.

Red = destructive or security-impacting action.

Red actions require heightened review, explicit approval, and a clear rollback or recovery plan where possible.

## Audit Log Requirement

Sentinel actions must be audit logged.

The audit log should record what was observed, what was recommended, what was approved, what was changed, when it happened, and what result was reported.

## Privacy and Behavior Awareness

Sentinel must never inspect encrypted payload contents.

Sentinel should be behavior-aware, not surveillance-oriented. It may summarize availability, timing, health, and operational anomalies, but it should not collect personal content or expand monitoring beyond Simon's documented operational needs.
