# Sample Platform Workload (`k8s/apps`)

Demonstrates a hardened Kubernetes workload running in the `platform-apps` namespace:

- Dedicated `ServiceAccount` (`platform-app-sa`) ready for **IRSA** (`eks.amazonaws.com/role-arn`).
- Non-root container execution (`runAsNonRoot: true`, `allowPrivilegeEscalation: false`, dropped capabilities).
- Explicit CPU/memory `requests` and `limits`, plus liveness and readiness probes.
- Shared **ALB Ingress** (`02-ingress-and-netpol.yaml`) using `alb.ingress.kubernetes.io/group.name` (FinOps) and TLS 1.3 policy.
- **NetworkPolicy** restricting pod ingress on port `8080` to the `observability` namespace and same-namespace callers.
