# ADR-0004: AWS Platform FinOps Cost Model and Right-Sizing

- **Status:** Accepted
- **Date:** 2026-12-11
- **Authors:** Deivdson Oliveira

## Context

Kubernetes platforms on AWS can easily become expensive if node groups, NAT Gateways, load balancers, and S3 storage are left unoptimized. This ADR establishes a transparent monthly cost baseline (`us-east-1`) and built-in FinOps levers for `dev` vs. `prod`.

## Decision

Adopt a tiered **Dev (~$147/month)** vs. **Prod Multi-AZ (~$341/month)** FinOps cost model in `us-east-1` using Terraform toggles (`single_nat_gateway`, `node_capacity_type`), shared ALB Ingress groups, S3 lifecycle tiering, and `$0` VPC S3 Gateway Endpoints.

## Monthly Cost Estimate (`us-east-1`)

| Component | Dev / Sandbox Config | Est. Dev Cost | Prod Config | Est. Prod Cost |
| --- | --- | --- | --- | --- |
| **EKS Control Plane** | 1 cluster | ~$73.00 | 1 cluster | ~$73.00 |
| **EKS Worker Nodes** | 2x `t3.medium` (Spot capacity) | ~$22.00 | 3x `m6i.large` (On-Demand + Spot mix) | ~$165.00 |
| **NAT Gateway** | `single_nat_gateway = true` (1 AZ) | ~$33.00 | Multi-AZ (2 NAT Gateways) | ~$66.00 |
| **Application Load Balancer** | 1 shared ALB (Ingress grouping) | ~$18.00 | 1 shared ALB + WAF | ~$25.00 |
| **S3 Storage + Lifecycle** | 50 GB Standard -> IA (30d) -> Glacier (90d) | ~$1.20 | 500 GB w/ Lifecycle + KMS | ~$12.00 |
| **VPC S3 Gateway Endpoint** | Private S3 routing | $0.00 | Private S3 routing | $0.00 |
| **Total Estimated Monthly** | **Dev Baseline** | **~$147 / mo** | **Prod Multi-AZ** | **~$341 / mo** |

## Key FinOps Levers

1. **Shared ALB Ingress Group:** Consolidate multiple Kubernetes services behind a single ALB using Ingress annotations rather than provisioning 1 ALB (~$18/mo) per microservice.
2. **Spot Instances for Stateless Nodes:** Use EKS Managed Node Groups with `SPOT` capacity in `dev` and mixed Spot/On-Demand in `prod` (~60–70% compute savings).
3. **S3 Lifecycle Automation:** Automatically transition logs/artifacts to `STANDARD_IA` after 30 days, `GLACIER_IR` after 90 days, and expire non-current versions after 30 days.
4. **Local Parity (`Kind` + `LocalStack`):** Develop and test Kubernetes manifests, observability dashboards, and Terraform/S3 workflows locally at **$0/month** before applying to AWS.

## Alternatives Considered

- **Dedicated ALB per microservice + Multi-AZ NAT in all environments:** Rejected due to ~$50–$100/month of avoidable idle networking overhead in non-production.
- **On-Demand EC2 nodes everywhere:** Rejected in favor of Spot capacity in `dev` and mixed Spot/On-Demand in `prod`.

## Consequences

- **Positive:** Transparent cost model with built-in Terraform FinOps toggles and $0/month local Kind/LocalStack parity.
- **Negative:** Spot worker capacity in `dev` requires stateless, graceful-shutdown-ready pods to handle 2-minute interruption notices.
