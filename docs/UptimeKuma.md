# Uptime Kuma

Uptime Kuma is planned for Simon v1.2 as a self-hosted uptime monitor for Simon services and key external dependencies. It will provide a local dashboard for endpoint availability and can later be extended with notifications.

## Planned Checks

| Check | URL |
| --- | --- |
| Portainer HTTPS | `https://192.168.1.107:9443` |
| Open WebUI | `http://192.168.1.107:3000` |
| Ollama API | `http://192.168.1.107:11434` |
| GitHub repo | `https://github.com/JeremyNXA/Simon` |

Portainer currently uses a self-signed certificate. Certificate warnings for the Portainer HTTPS check are expected unless a trusted certificate is configured later.
