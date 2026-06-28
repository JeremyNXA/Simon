# Troubleshooting

This document provides first-response checks for Simon. Commands should be run deliberately and reviewed before making service changes.

## Check Service Definitions

Review the Compose files:

```bash
docker compose -f compose/portainer/docker-compose.yml config
docker compose -f compose/ollama/docker-compose.yml config
docker compose -f compose/open-webui/docker-compose.yml config
```

## Check Container Status

```bash
docker ps
```

## Check Logs

```bash
docker logs portainer
docker logs ollama
docker logs open-webui
```

## Check Ports

```bash
ss -tulpn
```

Expected published ports from the current Compose files:

- Portainer: `9000`, `9443`
- Ollama: `11434`
- Open WebUI: `3000`

## Common Areas to Inspect

- Docker daemon health.
- NVIDIA driver and container GPU runtime availability.
- Free disk space on the 2 TB SSD.
- Service data paths under `/opt/simon/data`.
- Open WebUI connectivity to `http://host.docker.internal:11434`.

