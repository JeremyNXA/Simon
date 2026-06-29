# Simon Infrastructure

Simon is the Infrastructure as Code repository for an Ubuntu AI server used to run local AI and management services. The repository captures the server's Docker Compose definitions, operational documentation, configuration notes, and future infrastructure plans.

This repository is documentation and source control for the host configuration. It does not contain application data, model data, backups, or mutable runtime state. Runtime data remains outside the repository under `/opt/simon/data`.

## Current Host

| Component | Detail |
| --- | --- |
| Operating system | Ubuntu 26.04 |
| CPU | Intel i7-9700K |
| Memory | 32 GB RAM |
| GPU | NVIDIA RTX 3060 12 GB |
| Storage | 2 TB Samsung SSD |

## Current Services

Simon currently runs its core services with Docker and Docker Compose.

| Service | Purpose | Compose path | Published ports |
| --- | --- | --- | --- |
| Docker | Container runtime for Simon services | Host-level dependency | N/A |
| Portainer | Docker management UI | `compose/portainer/docker-compose.yml` | `9000`, `9443` |
| Ollama | Local LLM runtime with GPU support | `compose/ollama/docker-compose.yml` | `11434` |
| Open WebUI | Browser UI for interacting with Ollama | `compose/open-webui/docker-compose.yml` | `3000` -> container `8080` |
| Uptime Kuma | Simon v1.2 service uptime monitoring | `compose/uptime-kuma/docker-compose.yml` | `3001` |

## Repository Layout

```text
simon/
├── docs/                 # Architecture, hardware, network, security, backup, and runbook documentation
├── compose/              # Docker Compose definitions grouped by service
├── scripts/              # Future operational scripts
├── configs/              # Future checked-in service configuration templates
├── assets/               # Diagrams and screenshots
└── notes/                # Working notes and implementation records
```

## Runtime Data Boundary

The Compose files reference persistent service data under `/opt/simon/data`, including:

- `/opt/simon/data/ollama`
- `/opt/simon/data/open-webui`
- `/opt/simon/data/uptime-kuma`

Those paths are intentionally not copied into this repository. Do not commit runtime data, model files, database files, secrets, or generated backups.

## Quick Health Check

Run the read-only host healthcheck anytime from the repository root:

```bash
./scripts/healthcheck.sh
```

The healthcheck shows hostname, uptime, disk usage, memory, Docker containers, NVIDIA GPU status, and listening ports.

To verify Docker GPU access, run:

```bash
./scripts/gpu-test.sh
```

The GPU test runs `nvidia-smi` on the host, then runs `nvidia-smi` inside `nvidia/cuda:13.0.0-base-ubuntu24.04` using Docker GPU access.

## Operating Principles

- Treat this repository as the source of truth for intended infrastructure configuration.
- Keep service data outside Git.
- Review Compose changes before applying them to the server.
- Avoid stopping, restarting, or modifying running services as part of documentation-only work.
- Document manual operational changes in `CHANGELOG.md` or `notes/`.

## Sentinel

Sentinel is the planned Simon operations assistant. It starts in Observer Mode, follows the motto "Know before you act.", and is governed by documented guardrails before any automation is introduced.

Sentinel v0.1 is documentation-only. Future phases will add read-only health reporting, local status APIs, Open WebUI tool integration, baseline collection, Uptime Kuma awareness, IoT behavior summaries, and eventually a Simon operations assistant.

## Documentation

- `docs/Architecture.md` describes the high-level system layout.
- `docs/Hardware.md` records host hardware.
- `docs/Network.md` records exposed ports and network assumptions.
- `docs/Services.md` documents currently deployed services.
- `docs/UptimeKuma.md` documents the planned Simon v1.2 Uptime Kuma monitoring checks.
- `docs/Security.md` records security posture and follow-up work.
- `docs/Backups.md` defines backup scope and open decisions.
- `docs/Troubleshooting.md` provides first-response checks.
- `docs/Engineering/Sentinel-Constitution.md` defines Sentinel's authority model and operating philosophy.
- `docs/Engineering/Sentinel-Capabilities.md` maps Sentinel's planned awareness areas.
- `docs/Engineering/Sentinel-Guardrails.md` records Sentinel's safety, privacy, and approval boundaries.
- `docs/Engineering/Sentinel-Roadmap.md` tracks Sentinel's phased path toward a Simon operations assistant.
- `runbooks/Healthcheck.md` explains the Simon healthcheck and GPU test.
