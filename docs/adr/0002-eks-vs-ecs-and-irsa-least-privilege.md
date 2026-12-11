# ADR-0002: Amazon EKS vs. ECS and IAM Roles for Service Accounts (IRSA)

- **Status:** Accepted
- **Date:** 2026-12-11
- **Authors:** Deivdson Oliveira

## Context

Platform teams standardizing on Kubernetes need portable orchestration, GitOps/Helm compatibility, and fine-grained pod-level AWS permissions. Historically, teams attached broad IAM permissions to EC2 worker node instance profiles, allowing any pod on a node to assume all node permissions (violating least privilege).

## Decision

1. **Orchestration:** Standardize on **Amazon EKS** (with **Kind** for zero-cost local parity) to support portable Helm charts, OpenTelemetry DaemonSets/Deployments, and Kubernetes-native ingress (`AWS Load Balancer Controller`).
2. **Pod Identity (IRSA):** Enable the EKS **OIDC Provider** and bind scoped IAM Roles to specific Kubernetes `ServiceAccount`s via **IAM Roles for Service Accounts (IRSA)**—e.g.:
   - `platform-app-sa`: scoped solely to `s3:GetObject` / `s3:PutObject` on the dedicated platform artifacts bucket prefix.
   - `aws-load-balancer-controller`: scoped to ALB/TargetGroup management.
3. **Security Hardening:** Enable EKS control-plane audit/authenticator logging, KMS envelope encryption for Kubernetes Secrets, restricted control-plane CIDR access, and **IMDSv2 (`http_tokens = required`)** on worker nodes to block SSRF credential theft.

## Alternatives Considered

| Option | Pros | Cons | Verdict |
| --- | --- | --- | --- |
| **Amazon ECS (Fargate)** | $0 control-plane fee, simpler ops | Less portable across clouds/local Kind; fewer Kubernetes ecosystem integrations | Rejected for platform blueprint |
| **EC2 Node Instance Profile IAM** | Simple setup | Every pod on the node inherits node-wide AWS permissions | Rejected (security risk) |
| **Amazon EKS + IRSA** | Portable K8s ecosystem + per-pod least privilege | $73/mo control plane + OIDC/IAM wiring | **Accepted** |

## Consequences

- **Positive:** Strict pod-level IAM boundaries; local reproducibility via `Kind` + `LocalStack`.
- **Negative:** Requires managing EKS control plane upgrades and add-on versions (VPC CNI, CoreDNS, kube-proxy, ALB Controller).
