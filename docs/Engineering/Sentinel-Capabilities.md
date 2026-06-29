# Sentinel Capabilities

Sentinel v0.1 defines the intended capability map for a future Simon operations assistant. These capabilities describe observation and explanation areas before automation is added.

## Capability Areas

- Host health: summarize CPU, memory, disk, uptime, load, temperature, and service reachability.
- Docker intelligence: inspect containers, Compose projects, images, ports, health states, restart history, logs metadata, and resource usage.
- GPU intelligence: report NVIDIA GPU presence, driver status, utilization, VRAM use, CUDA availability, and container GPU access.
- Ollama/model awareness: identify available local models, model storage pressure, Ollama service health, and model runtime behavior.
- Git/repository awareness: summarize repository status, changed files, branch state, documentation gaps, and pending infrastructure changes.
- Documentation search: answer Simon operations questions from checked-in documentation and runbooks.
- Uptime Kuma awareness: understand monitor status, recent incidents, response times, and planned monitoring coverage.
- IoT/device behavior awareness: summarize device availability, recurring offline periods, and unusual behavior patterns without inspecting private payload contents.
- Network behavior baselines: track normal service ports, host communication patterns, endpoint availability, and meaningful deviations from baseline.
- Future Home Assistant integration: connect Simon operations awareness with home automation state once security, privacy, and network boundaries are defined.
- Future security integrations: incorporate tools such as CrowdSec and Wazuh after their deployment, data scope, alert handling, and storage impact are documented.

## Initial Scope

Sentinel v0.1 is documentation-only. It defines what Sentinel should become, not a deployed service or automation system.
