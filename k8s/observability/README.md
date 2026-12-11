# Kubernetes Observability Stack (`k8s/observability`)

Vendor-neutral observability stack for `aws-k8s-platform-blueprint`, portable across **Amazon EKS** and local **Kind** clusters:

- **OpenTelemetry Collector** (`4317` OTLP gRPC, `4318` OTLP HTTP, `8889` Prometheus exporter)
- **Prometheus** (scrapes `otel-collector` and pods annotated with `prometheus.io/scrape: "true"`)
- **Grafana** (pre-provisioned with the Prometheus datasource and a `Platform Overview` dashboard)

## Usage

```bash
kubectl apply -f k8s/observability/
kubectl -n observability rollout status deployment/otel-collector
kubectl -n observability rollout status deployment/prometheus
kubectl -n observability rollout status deployment/grafana

# Port-forward Grafana (default credentials: admin / admin)
kubectl -n observability port-forward svc/grafana 3000:3000
```
