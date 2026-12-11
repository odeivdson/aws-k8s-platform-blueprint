#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Deleting Kind cluster aws-k8s-blueprint..."
kind delete cluster --name aws-k8s-blueprint || true

echo "Stopping LocalStack..."
docker compose -f "${SCRIPT_DIR}/docker-compose.localstack.yml" down -v
