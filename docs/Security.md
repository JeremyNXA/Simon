# Security

Simon currently exposes management and AI services directly on host ports as defined in the Compose files. Security hardening should be completed before expanding the service footprint or exposing services beyond a trusted local network.

## Current Security-Relevant Details

- Portainer has access to `/var/run/docker.sock`, which grants broad control over Docker on the host.
- Ollama is published on host port `11434`.
- Open WebUI is published on host port `3000`.
- Persistent service data is stored under `/opt/simon/data`.
- Secrets and runtime data are intentionally excluded from this repository.

## Recommended Follow-Up

- Define firewall rules for trusted client networks.
- Decide whether to place browser-facing services behind a reverse proxy with TLS.
- Add an explicit secrets management strategy.
- Avoid committing `.env` files, keys, certificates, tokens, database files, or backups.
- Evaluate CrowdSec and Wazuh as part of the security roadmap.

