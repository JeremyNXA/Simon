# Roadmap

This roadmap tracks planned infrastructure additions for Simon. Items are not committed deployment decisions until their Compose files, configuration, security model, and backup requirements are documented.

## Planned Services

| Service | Purpose | Status | Notes |
| --- | --- | --- | --- |
| Grafana | Metrics dashboards and visualization | Planned | Pair with Prometheus for host and container observability. |
| Prometheus | Metrics collection and time-series storage | Planned | Define scrape targets, retention, and storage location before deployment. |
| Uptime Kuma | Service uptime and endpoint monitoring | Simon v1.2 in progress | Compose prepared; planned checks documented before deployment. |
| Home Assistant | Home automation platform | Planned | Requires careful network, device, and backup planning. |
| n8n | Workflow automation | Planned | Requires secret management and persistent database planning. |
| CrowdSec | Behavior-based intrusion detection and response | Planned | Evaluate host and reverse proxy integration points. |
| Wazuh | Security monitoring and endpoint visibility | Planned | Larger footprint; validate storage and memory impact before deployment. |

## Future Simon v2.0 Track

| Track | Purpose | Status | Notes |
| --- | --- | --- | --- |
| Sentinel | Simon operations assistant | v0.1 documentation | Begin with Observer Mode, read-only reporting, documented guardrails, and explicit approval before operational actions. |

## Near-Term Tasks

- Confirm the desired domain name, local DNS strategy, and TLS approach.
- Define a secrets management pattern before adding services that require credentials.
- Add backup procedures for Compose files, service configs, and persistent data.
- Add monitoring and alerting before expanding the service footprint.
- Prepare and review Uptime Kuma for Simon v1.2 before deployment.
- Document recovery procedures for Ollama and Open WebUI data.

## Decision Log

| Date | Decision | Notes |
| --- | --- | --- |
| 2026-06-27 | Initial IaC repository created | Captures current Compose services and base documentation. |
