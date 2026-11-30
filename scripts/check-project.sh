#!/usr/bin/env bash
set -euo pipefail

required=(
  Dockerfile
  compose.yaml
  compose.staging.yaml
  requirements.txt
  requirements-dev.txt
  app.py
  tests/test_smoke.py
  .github/workflows/ci.yml
  scripts/wait-healthy.sh
)

status=0
for f in "${required[@]}"; do
  if [ -e "$f" ]; then
    echo "OK: $f"
  else
    echo "MISSING: $f" >&2
    status=1
  fi
done

if git ls-files --error-unmatch .env .env.staging .env.deploy >/dev/null 2>&1; then
  echo "SECRET_FILE_TRACKED" >&2
  status=1
else
  echo "OK: no secret env files tracked"
fi

exit $status
