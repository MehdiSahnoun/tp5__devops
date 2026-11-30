#!/usr/bin/env bash
set -euo pipefail

URL="${1:-http://localhost:8080/health}"
for i in $(seq 1 12); do
  if curl -fsS "$URL"; then
    echo 'staging sain'
    exit 0
  fi
  sleep 5
done

echo 'staging non sain' >&2
exit 1
