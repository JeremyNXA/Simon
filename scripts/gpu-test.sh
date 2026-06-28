#!/usr/bin/env bash
set -euo pipefail

echo "== Host NVIDIA GPU =="
nvidia-smi

echo
echo "== Docker GPU Access =="
docker run --rm --gpus all nvidia/cuda:13.0.0-base-ubuntu24.04 nvidia-smi
