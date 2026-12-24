#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/../frontend"

exec flutter run \
  -d web-server \
  --web-hostname=0.0.0.0 \
  --web-port=8080