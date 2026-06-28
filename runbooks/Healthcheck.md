# Healthcheck

Use the Simon healthcheck when you want a quick, read-only snapshot of host health and service visibility.

## Run

From the repository root:

```bash
./scripts/healthcheck.sh
```

The script is safe to run anytime. It does not restart services, change Docker containers, modify runtime data, or write to `/opt/simon/data`.

For a direct GPU container runtime test, run:

```bash
./scripts/gpu-test.sh
```

The GPU test runs `nvidia-smi` on the host, then starts a temporary CUDA container with GPU access and runs `nvidia-smi` inside it.

## Normal Output

Expected healthcheck output should show:

- Host information for the Simon server.
- Uptime without unexpected recent reboots.
- Disk filesystems with reasonable free space.
- Memory with available RAM and no obvious exhaustion.
- Docker containers for Simon services, including Portainer, Ollama, and Open WebUI.
- NVIDIA GPU details for the RTX 3060.
- Listening ports that match documented services, including `3000`, `9000`, `9443`, and `11434` when those services are running.

The GPU test should show NVIDIA GPU details twice: once from the host and once from inside the CUDA container.

## Red Flags

Common issues to investigate:

- Disk usage at or above 90%, especially on the root filesystem or data volumes.
- Very low available memory or swap-heavy behavior.
- Missing Docker output, Docker daemon connection errors, or expected containers not listed.
- `nvidia-smi` errors, missing NVIDIA driver output, or no GPU detected.
- Docker GPU test failures such as missing NVIDIA container runtime support.
- Unexpected listening ports or expected service ports missing.
- Uptime showing an unexpected recent reboot.
