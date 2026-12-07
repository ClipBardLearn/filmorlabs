#!/usr/bin/env bash
set -euo pipefail

load_worker() {
  local state="$1" count="$2" acc=0
  for ((i = 0; i < count; i++)); do
    acc=$(((  acc + state + i * 58 ) % 997))
  done
  echo "$acc"
}

load_worker 58 58
