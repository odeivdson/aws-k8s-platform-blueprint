$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RootDir = Split-Path -Parent $ScriptDir

Write-Host "[1/4] Starting LocalStack (S3, IAM, STS)..."
docker compose -f "$ScriptDir\docker-compose.localstack.yml" up -d --wait

Write-Host "[2/4] Creating Kind cluster (aws-k8s-blueprint)..."
$prevPref = $ErrorActionPreference
$ErrorActionPreference = "Continue"
$clusters = kind get clusters 2>$null
$ErrorActionPreference = $prevPref
if (-not ($clusters -contains "aws-k8s-blueprint")) {
    kind create cluster --config "$ScriptDir\kind-config.yaml"
} else {
    Write-Host "  Kind cluster aws-k8s-blueprint already exists."
}

Write-Host "[3/4] Deploying Observability stack (OTel, Prometheus, Grafana)..."
kubectl apply -f "$RootDir\k8s\observability\"

Write-Host "[4/4] Deploying Sample Platform App and waiting for rollouts..."
kubectl apply -f "$RootDir\k8s\apps\"
kubectl -n observability rollout status deployment/otel-collector --timeout=120s
kubectl -n observability rollout status deployment/prometheus --timeout=120s
kubectl -n observability rollout status deployment/grafana --timeout=120s
kubectl -n platform-apps rollout status deployment/platform-echo --timeout=120s

Write-Host "Local platform is READY!"
Write-Host "  Grafana     : kubectl -n observability port-forward svc/grafana 3000:3000 (admin/admin)"
Write-Host "  Prometheus  : kubectl -n observability port-forward svc/prometheus 9090:9090"
Write-Host "  Sample App  : kubectl -n platform-apps port-forward svc/platform-echo 8080:80"
