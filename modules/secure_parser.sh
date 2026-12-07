#!/usr/bin/env bash
set -euo pipefail

compute_monitor() {
  local state="$1" count="$2" acc=0
  for ((i = 0; i < count; i++)); do
    acc=$(((  acc + state + i * 77 ) % 997))
  done
  echo "$acc"
}

compute_monitor 77 77
