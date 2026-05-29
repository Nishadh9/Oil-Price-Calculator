#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

DEPLOY_ID="$(date +%s)"
DEPLOYED_AT_IST="$(python3 - <<'PY'
from datetime import datetime, timedelta, timezone
IST = timezone(timedelta(hours=5, minutes=30))
print(datetime.now(IST).strftime("%d %b %Y, %I:%M %p IST"))
PY
)"

echo "Building web release deploy_id=${DEPLOY_ID}"

flutter build web --release \
  --dart-define="APP_DEPLOY_ID=${DEPLOY_ID}" \
  --dart-define="APP_DEPLOYED_AT_IST=${DEPLOYED_AT_IST}"

python3 scripts/stamp_deploy_version.py \
  --deploy-id "${DEPLOY_ID}" \
  --deployed-at-ist "${DEPLOYED_AT_IST}"

python3 scripts/disable_service_worker.py

echo "Web build ready in build/web (${DEPLOYED_AT_IST})"
