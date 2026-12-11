# aws-k8s-platform-blueprint

![Status](https://img.shields.io/badge/Status-In%20Progress-yellow)
![AWS](https://img.shields.io/badge/Cloud-AWS-orange)
![Kubernetes](https://img.shields.io/badge/Orchestration-Kubernetes%20%2F%20EKS-blue)
![IaC](https://img.shields.io/badge/IaC-Terraform-purple)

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
            NAT["NAT Gateway"]
        end
        subgraph Private["Private Subnets (AZ-a / AZ-b)"]
            EKS["EKS Worker Nodes"]
            Obs["Grafana + Prometheus + OpenTelemetry"]
            EKS --> Obs
        end
    end
    EKS --> S3["S3 (Encrypted + Lifecycle Policies)"]
    EKS --> NAT
```

---

## AWS SAA-C03 & Platform Focus

- **Networking:** VPC, Multi-AZ Public/Private Subnets, Route Tables, NAT Gateway, Security Groups.
- **Compute & Ingress:** Amazon EKS, Application Load Balancer (ALB).
- **Security & Storage:** IAM Roles (least privilege), S3 encryption (SSE-S3/KMS) & lifecycle rules.
- **Observability:** Metrics, traces, and dashboards with Prometheus, OpenTelemetry, and Grafana.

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
- [ ] ADRs (VPC isolation, EKS vs. ECS trade-offs, Observability strategy)
- [ ] Terraform modules (VPC Multi-AZ, IAM, S3, EKS)
- [ ] Observability stack manifests (Grafana, Prometheus, OpenTelemetry)
- [ ] Local Kind / LocalStack validation guide
