# Backups

This repository tracks infrastructure definitions and documentation. It does not contain service runtime data.

## Backup Scope

Backups should account for:

- This Git repository.
- Docker Compose files under `/opt/simon/compose` and this repository's `compose/` directory.
- Persistent service data under `/opt/simon/data`.
- Any future configuration files or secrets stored outside Git.

## Current Persistent Data Paths

- `/opt/simon/data/ollama`
- `/opt/simon/data/open-webui`

## Open Decisions

- Backup destination.
- Backup frequency.
- Retention policy.
- Restore testing schedule.
- Whether AI model files should be backed up or re-pulled after recovery.

## Repository Rule

Do not commit backup archives, database dumps, model files, or service data into this repository.

