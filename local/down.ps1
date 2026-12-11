$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "Deleting Kind cluster aws-k8s-blueprint..."
kind delete cluster --name aws-k8s-blueprint

Write-Host "Stopping LocalStack..."
docker compose -f "$ScriptDir\docker-compose.localstack.yml" down -v
