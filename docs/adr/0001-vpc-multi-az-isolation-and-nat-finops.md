# ADR-0001: Multi-AZ VPC Isolation, S3 Gateway Endpoint, and NAT FinOps Toggle

- **Status:** Accepted
- **Date:** 2026-12-11
- **Authors:** Deivdson Oliveira

## Context

Production Kubernetes workloads on AWS require high availability across multiple Availability Zones (AZs) and strict network isolation so worker nodes and pods are never directly exposed to the public internet. At the same time, NAT Gateways are one of the highest fixed-cost components in non-production AWS VPCs (~$32.40/month per AZ plus data-processing charges).

## Decision

We will provision a **Multi-AZ VPC** across **2 Availability Zones** (`az-a`, `az-b`) with:
1. **Public Subnets:** Host the Internet-facing **Application Load Balancer (ALB)** and **NAT Gateway(s)**.
2. **Private Subnets:** Host **EKS Worker Nodes** and internal platform services (`Prometheus`, `Grafana`, `OpenTelemetry Collector`), with zero public IPs.
3. **S3 Gateway VPC Endpoint (`$0`):** Routes all S3 traffic (container image layers, logs, artifacts) directly over the AWS private backbone, bypassing NAT Gateway data-processing charges ($0.045/GB).
4. **VPC Flow Logs:** Enabled (`ALL` traffic) to a CloudWatch Log Group with bounded retention (14 days) for network auditing and SAA-C03 security compliance.
5. **FinOps NAT Gateway Toggle (`single_nat_gateway`):**
   - `dev` / `staging`: `single_nat_gateway = true` (~$32.40/mo saved per avoided AZ).
   - `prod`: `single_nat_gateway = false` (1 NAT Gateway per AZ for true AZ-failure resilience).

## Alternatives Considered

| Option | Pros | Cons | Verdict |
| --- | --- | --- | --- |
| **Public subnets only for EKS nodes** | Zero NAT Gateway cost | Violates defense-in-depth; exposes nodes to internet scans | Rejected |
| **Always 1 NAT Gateway per AZ** | Maximum AZ fault tolerance | Doubles non-prod NAT baseline cost (~$65/mo idle) | Parameterized (`single_nat_gateway`) |
| **Multi-AZ VPC + S3 Gateway Endpoint + FinOps toggle** | Private node isolation, $0 S3 private routing, Prod/Non-Prod cost control | Single NAT in non-prod has AZ dependency for egress | **Accepted** |

## Consequences

- **Positive:** Satisfies AWS SAA-C03 networking best practices, eliminates S3 egress charges through NAT, and keeps non-prod costs predictable.
- **Negative:** In `dev` (`single_nat_gateway = true`), an outage in the NAT AZ interrupts outbound internet access for both private subnets (acceptable for non-prod).
