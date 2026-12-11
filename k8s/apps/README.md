# Sample Platform Workload (`k8s/apps`)

Demonstrates a hardened Kubernetes workload running in the `platform-apps` namespace:

- Dedicated `ServiceAccount` (`platform-app-sa`) ready for **IRSA** (`eks.amazonaws.com/role-arn`).
- Non-root container execution (`runAsNonRoot: true`, `allowPrivilegeEscalation: false`, dropped capabilities).
- Explicit CPU/memory `requests` and `limits`, plus liveness and readiness probes.
- Annotated for Prometheus scraping (`prometheus.io/scrape: "true"`).
