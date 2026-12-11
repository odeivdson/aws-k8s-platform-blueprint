# Architecture Decision Records

This directory captures the core infrastructure, security, observability, and FinOps decisions for `aws-k8s-platform-blueprint`.

| ADR | Title | Status | Focus |
| --- | --- | --- | --- |
| [ADR-0001](0001-vpc-multi-az-isolation-and-nat-finops.md) | Multi-AZ VPC Isolation, S3 Gateway Endpoint, and NAT FinOps Toggle | Accepted | AWS SAA-C03 Networking, FinOps |
| [ADR-0002](0002-eks-vs-ecs-and-irsa-least-privilege.md) | Amazon EKS vs. ECS and IAM Roles for Service Accounts (IRSA) | Accepted | Kubernetes, IAM Least Privilege |
| [ADR-0003](0003-observability-prometheus-grafana-otel.md) | OpenTelemetry, Prometheus, and Grafana Observability Stack | Accepted | Platform Observability |
| [ADR-0004](0004-aws-finops-platform-cost-model.md) | AWS Platform FinOps Cost Model and Right-Sizing | Accepted | FinOps, Cost Governance |
