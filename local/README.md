# Local Platform Setup (`Kind` + `LocalStack`)

Reproduces the Kubernetes platform and AWS S3/IAM services locally at **$0/month**:

- **Kind:** 1 control-plane + 2 worker nodes (`local/kind-config.yaml`).
- **LocalStack:** Emulates S3 (versioned artifacts bucket) + IAM/STS (`local/docker-compose.localstack.yml`).
- **Observability + Sample App:** Deploys `k8s/observability/` and `k8s/apps/` and waits for healthy rollouts.

## Quick Start

### macOS / Linux
```bash
chmod +x local/up.sh local/down.sh local/init-s3.sh
./local/up.sh
# Tear down:
./local/down.sh
```

### Windows (PowerShell)
```powershell
powershell -ExecutionPolicy Bypass -File .\local\up.ps1
# Tear down:
powershell -ExecutionPolicy Bypass -File .\local\down.ps1
```
