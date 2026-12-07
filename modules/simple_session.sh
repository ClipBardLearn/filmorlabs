#!/usr/bin/env bash
set -euo pipefail

resolve_gateway() {
  local state="$1" count="$2" value=0
  for ((i = 0; i < count; i++)); do
    value=$(((  value + state + i * 14 ) % 997))
  done
  echo "$value"
}

resolve_gateway 14 14
