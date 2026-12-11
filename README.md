# aws-k8s-platform-blueprint

![Status](https://img.shields.io/badge/Status-In%20Progress-yellow)
![AWS](https://img.shields.io/badge/Cloud-AWS-orange)
![Kubernetes](https://img.shields.io/badge/Orchestration-Kubernetes%20%2F%20EKS-blue)
![IaC](https://img.shields.io/badge/IaC-Terraform-purple)
![License](https://img.shields.io/badge/License-MIT-blue)

A production-oriented **Platform Engineering & Infrastructure Blueprint** using **Terraform** to provision a secure, multi-AZ AWS foundation with **Kubernetes (EKS)** and full **Observability** (**Grafana**, **Prometheus**, and **OpenTelemetry**), plus local reproducibility via **Kind / LocalStack**.

---

## Problem & Solution

Spinning up a secure, observable Kubernetes platform requires consistent networking, identity boundaries, ingress, storage lifecycle policies, and telemetry from day one.

This blueprint provides:
- A **Multi-AZ VPC** architecture with public/private subnet isolation, NAT Gateways, Route Tables, and Security Groups.
- **EKS** cluster provisioning with **IAM Roles for Service Accounts (IRSA)** and **ALB** ingress.
- Encrypted **S3** buckets with automated lifecycle policies for logs/artifacts.
- Pre-wired **Grafana + Prometheus + OpenTelemetry** observability stack.

---

## Architecture Overview

```mermaid
flowchart TB
    Internet["Internet"] --> ALB["Application Load Balancer (Public Subnets)"]
    subgraph VPC["AWS VPC (Multi-AZ)"]
        subgraph Public["Public Subnets (AZ-a / AZ-b)"]
            ALB
            NAT["NAT Gateway (FinOps Toggle)"]
        end
        subgraph Private["Private Subnets (AZ-a / AZ-b)"]
            EKS["EKS Worker Nodes (IMDSv2)"]
            Obs["Grafana + Prometheus + OpenTelemetry"]
            EKS --> Obs
        end
        S3EP["S3 Gateway Endpoint ($0)"]
    end
    EKS -->|IRSA OIDC Least Privilege| S3EP --> S3["S3 (KMS Encrypted + Lifecycle)"]
    EKS --> NAT
```

---

## AWS SAA-C03 & Platform Focus

- **Networking:** VPC, Multi-AZ Public/Private Subnets, Route Tables, NAT Gateway, Security Groups.
- **Compute & Ingress:** Amazon EKS, Application Load Balancer (ALB).
- **Security & Storage:** IAM Roles (least privilege), S3 encryption (SSE-S3/KMS) & lifecycle rules.
- **Architecture Governance:** ADRs in [`docs/adr/`](docs/adr/README.md) ([ADR-0001](docs/adr/0001-vpc-multi-az-isolation-and-nat-finops.md), [ADR-0002](docs/adr/0002-eks-vs-ecs-and-irsa-least-privilege.md), [ADR-0003](docs/adr/0003-observability-prometheus-grafana-otel.md), [ADR-0004](docs/adr/0004-aws-finops-platform-cost-model.md)).

---

## Planned Repository Structure

```text
├── docs/
│   └── adr/               # Architecture Decision Records & network/security trade-offs
├── infra/
│   └── terraform/         # VPC, IAM, EKS, ALB, and S3 modules
├── k8s/
│   └── observability/     # Grafana, Prometheus & OpenTelemetry manifests/Helm values
└── local/                 # Kind + LocalStack quickstart setup
```

---

## Roadmap

- [x] Repository & platform blueprint scope definition
- [x] ADRs (VPC isolation, EKS vs. ECS & IRSA, Observability strategy, FinOps cost model)
- [ ] Terraform modules (VPC Multi-AZ, IAM/IRSA, S3, EKS, ALB)
- [ ] Observability stack manifests (Grafana, Prometheus, OpenTelemetry)
- [ ] Local Kind / LocalStack validation guide
