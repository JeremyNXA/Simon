# Services

Simon currently runs Docker-based infrastructure for container management and local AI.

## Docker

Docker is the host container runtime. Service definitions are managed through Docker Compose files stored under `compose/`.

## Portainer

Portainer provides a web UI for managing Docker.

- Compose file: `compose/portainer/docker-compose.yml`
- Image: `portainer/portainer-ce:latest`
- Container name: `portainer`
- Restart policy: `unless-stopped`
- Published ports: `9000`, `9443`
- Host integration: `/var/run/docker.sock`

## Ollama

Ollama provides local LLM serving.

- Compose file: `compose/ollama/docker-compose.yml`
- Image: `ollama/ollama:latest`
- Container name: `ollama`
- Restart policy: `unless-stopped`
- Published port: `11434`
- Data path: `/opt/simon/data/ollama`
- GPU reservation: NVIDIA GPU access with `capabilities: [gpu]`

## Open WebUI

Open WebUI provides a browser UI for interacting with Ollama.

- Compose file: `compose/open-webui/docker-compose.yml`
- Image: `ghcr.io/open-webui/open-webui:main`
- Container name: `open-webui`
- Restart policy: `unless-stopped`
- Published port: `3000` mapped to container `8080`
- Data path: `/opt/simon/data/open-webui`
- Ollama endpoint: `http://host.docker.internal:11434`

