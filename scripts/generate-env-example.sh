#!/usr/bin/env bash
# Generates .env.example from .env by extracting only keys (no values).
# Safe to run: it never reads or emits values.

set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
env_file="$root/.env"
example_file="$root/.env.example"

if [[ ! -f "$env_file" ]]; then
  echo "No .env file found at $env_file" >&2
  exit 1
fi

# Extract only key names from uncommented KEY=... lines.
# This regex stops at the first '=' and never captures the value.
grep -o '^[A-Za-z_][A-Za-z0-9_]*' "$env_file" | while read -r key; do
  echo "${key}="
done > "$example_file"

echo "Generated $example_file with $(wc -l < "$example_file") keys."
