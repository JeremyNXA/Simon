# Hardware

Simon is an Ubuntu AI server with consumer workstation-class CPU, GPU, memory, and SSD storage.

| Component | Detail |
| --- | --- |
| Operating system | Ubuntu 26.04 |
| CPU | Intel i7-9700K |
| Memory | 32 GB RAM |
| GPU | NVIDIA RTX 3060 12 GB |
| Storage | 2 TB Samsung SSD |

## Operational Notes

- The NVIDIA RTX 3060 is used by Ollama for GPU-accelerated local model workloads.
- The 12 GB GPU memory budget should be considered when selecting local models.
- The 32 GB system memory budget should be considered before adding observability and security services with heavier footprints.
- The 2 TB SSD stores the operating system, containers, service data, and local AI model data.

