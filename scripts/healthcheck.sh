#!/usr/bin/env bash
set -u

section() {
  printf '\n== %s ==\n' "$1"
}

run_or_warn() {
  local label="$1"
  local command_name="$2"
  shift 2

  section "$label"
  if command -v "$command_name" >/dev/null 2>&1; then
    "$@"
  else
    printf 'WARN: %s is not installed or not in PATH.\n' "$command_name"
  fi
}

section "Host"
hostnamectl 2>/dev/null || hostname

section "Uptime"
uptime

run_or_warn "Disk Usage" df df -h

run_or_warn "Memory" free free -h

run_or_warn "Docker Containers" docker docker ps --format 'table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}'

run_or_warn "NVIDIA GPU Status" nvidia-smi nvidia-smi

section "Listening Ports"
if command -v ss >/dev/null 2>&1; then
  ss -tulpen
elif command -v netstat >/dev/null 2>&1; then
  netstat -tulpen
else
  printf 'WARN: neither ss nor netstat is installed or in PATH.\n'
fi
