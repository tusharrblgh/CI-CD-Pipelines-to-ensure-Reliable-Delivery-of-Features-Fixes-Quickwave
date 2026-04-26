#!/usr/bin/env bash
set -euo pipefail
LOCAL_IMAGE="$1"; REMOTE_IMAGE="$2"
docker tag "$LOCAL_IMAGE" "$REMOTE_IMAGE"
docker push "$REMOTE_IMAGE"
