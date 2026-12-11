# ADR-0003: OpenTelemetry, Prometheus, and Grafana Observability Stack

- **Status:** Accepted
- **Date:** 2026-12-11
- **Authors:** Deivdson Oliveira

## Context

A platform blueprint must give engineering teams metrics, dashboards, and vendor-neutral telemetry collection out of the box, without locking workloads into proprietary agents or incurring high per-metric SaaS/CloudWatch ingestion bills in non-production environments.

## Decision

We will deploy an open-standards observability stack inside the Kubernetes cluster (`observability` namespace):
1. **OpenTelemetry Collector:** Receives OTLP (gRPC `4317` / HTTP `4318`) metrics and traces from workloads, decouples applications from backends, and exposes Prometheus-format metrics.
2. **Prometheus:** Scrapes Kubernetes pods, cluster components, and the OpenTelemetry Collector via standard `prometheus.io/scrape` annotations.
3. **Grafana:** Pre-provisioned with Prometheus datasource and platform dashboards (cluster/workload health and OTLP pipeline metrics) via ConfigMaps so dashboards are Git-versioned and reproducible on both **EKS** and **Kind**.

## Alternatives Considered

| Option | Pros | Cons | Verdict |
| --- | --- | --- | --- |
| **CloudWatch Container Insights only** | Native AWS integration | Expensive custom-metric ingestion at scale; not reproducible locally in Kind | Rejected as primary |
| **Managed SaaS (Datadog/New Relic)** | Rich UI, low ops | High per-host/per-GB cost; requires external credentials | Rejected for blueprint |
| **OpenTelemetry + Prometheus + Grafana** | Vendor-neutral, GitOps-friendly, identical on Kind & EKS | Requires cluster memory/CPU and retention sizing | **Accepted** |

## Consequences

- **Positive:** Identical observability experience locally (`Kind`) and in AWS (`EKS`); zero vendor lock-in.
- **Negative:** In-cluster Prometheus requires persistent volume sizing and retention limits (e.g., 7–15 days) in production, or remote-write to Amazon Managed Service for Prometheus (AMP) for long-term HA.
