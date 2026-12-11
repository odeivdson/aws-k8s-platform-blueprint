# Terraform AWS Platform Blueprint (`infra/terraform`)

Modular AWS Infrastructure-as-Code for `aws-k8s-platform-blueprint`, aligned with **AWS SAA-C03**, **IAM Least Privilege (IRSA)**, and **FinOps**.

## Modules

- **`modules/vpc`:** Multi-AZ VPC (2 AZs, public & private subnets), FinOps `single_nat_gateway` toggle, `$0` S3 Gateway VPC Endpoint, and CloudWatch VPC Flow Logs.
- **`modules/s3`:** KMS-encrypted S3 artifacts bucket (`enable_key_rotation = true`), public access block, versioning, and automated lifecycle transitions (`STANDARD_IA` -> `GLACIER_IR`).
- **`modules/eks`:** Amazon EKS cluster with KMS Secrets encryption, control-plane logging, restricted API endpoint CIDRs, OIDC provider, and IMDSv2-enforced Managed Node Group (`SPOT` / `ON_DEMAND`).
- **`modules/iam_irsa`:** Pod-level IAM Roles for Service Accounts (IRSA) scoped to `platform-app-sa` (S3 + KMS least privilege) and `aws-load-balancer-controller`.

## Validation

```bash
cd infra/terraform
terraform init -backend=false
terraform fmt -check -recursive
terraform validate
trivy config --severity HIGH,CRITICAL .
```
