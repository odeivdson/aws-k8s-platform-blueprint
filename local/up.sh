#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"

echo "[1/4] Starting LocalStack (S3, IAM, STS)..."
docker compose -f "${SCRIPT_DIR}/docker-compose.localstack.yml" up -d --wait

echo "[2/4] Creating Kind cluster (aws-k8s-blueprint)..."
if ! kind get clusters | grep -qx "aws-k8s-blueprint"; then
  kind create cluster --config "${SCRIPT_DIR}/kind-config.yaml"
else
  echo "  Kind cluster aws-k8s-blueprint already exists."
fi

echo "[3/4] Deploying Observability stack (OTel, Prometheus, Grafana)..."
kubectl apply -f "${ROOT_DIR}/k8s/observability/"

echo "[4/4] Deploying Sample Platform App and waiting for rollouts..."
kubectl apply -f "${ROOT_DIR}/k8s/apps/"
kubectl -n observability rollout status deployment/otel-collector --timeout=120s
kubectl -n observability rollout status deployment/prometheus --timeout=120s
kubectl -n observability rollout status deployment/grafana --timeout=120s
kubectl -n platform-apps rollout status deployment/platform-echo --timeout=120s

echo "Local platform is READY!"
echo "  Grafana     : kubectl -n observability port-forward svc/grafana 3000:3000 (admin/admin)"
echo "  Prometheus  : kubectl -n observability port-forward svc/prometheus 9090:9090"
echo "  Sample App  : kubectl -n platform-apps port-forward svc/platform-echo 8080:80"
