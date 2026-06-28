# Architecture

Simon is an Ubuntu 26.04 AI server built around Docker-managed services. The current architecture is intentionally small: Docker provides the runtime, Portainer provides container management, Ollama provides local model serving, and Open WebUI provides a browser-based interface for users.

## High-Level Layout

```text
User browser
    |
    | HTTP :3000
    v
Open WebUI
    |
    | http://host.docker.internal:11434
    v
Ollama
    |
    | NVIDIA GPU access
    v
RTX 3060 12 GB
```

Portainer runs alongside the AI services and connects to the host Docker socket for management.

## Repository Boundaries

- `compose/` stores Docker Compose definitions.
- `docs/` stores operating documentation and design notes.
- `configs/` is reserved for future checked-in configuration templates.
- `scripts/` is reserved for future operational scripts.
- `assets/` stores diagrams and screenshots.
- Runtime service data stays under `/opt/simon/data` and is not part of this repository.

## Current Assumptions

- Docker is the primary service runtime.
- GPU-enabled workloads are served through Ollama.
- Open WebUI reaches Ollama through `host.docker.internal`.
- Persistent application data is stored outside Git.

