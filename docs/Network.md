# Network

This document records the current service exposure captured by the Docker Compose files in this repository.

| Service | Host port | Container port | Purpose |
| --- | --- | --- | --- |
| Portainer | `9000` | `9000` | Portainer HTTP UI |
| Portainer | `9443` | `9443` | Portainer HTTPS UI |
| Ollama | `11434` | `11434` | Ollama API |
| Open WebUI | `3000` | `8080` | Web UI for Ollama |

## Service Connectivity

Open WebUI is configured with:

```text
OLLAMA_BASE_URL=http://host.docker.internal:11434
```

The Open WebUI compose file also defines:

```text
host.docker.internal:host-gateway
```

This allows the Open WebUI container to reach Ollama through the Docker host gateway.

## Open Questions

- Local DNS name for Simon.
- Whether services should remain directly exposed on host ports or move behind a reverse proxy.
- TLS termination strategy.
- Firewall policy and trusted management networks.

