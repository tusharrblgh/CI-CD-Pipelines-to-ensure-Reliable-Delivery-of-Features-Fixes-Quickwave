#!/usr/bin/env bash
set -euo pipefail
IMAGE="$1"; ENV="${2:-dev}"
kubectl apply -k "k8s/overlays/$ENV"
kubectl -n quickwave set image deployment/quickwave-api quickwave-api="$IMAGE"
kubectl -n quickwave rollout status deployment/quickwave-api
