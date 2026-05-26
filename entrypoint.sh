#!/usr/bin/env bash
set -euo pipefail
: "${CLAMS_DATA_ROOT:=/data}"

if [ ! -f "${CLAMS_DATA_ROOT}/instance.toml" ]; then
  echo "clams: not set up yet. SSH in and run 'clams server setup', then restart."
  exec sleep infinity
fi

exec clams server run