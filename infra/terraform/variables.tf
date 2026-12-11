variable "project_name" {
  description = "Project prefix for AWS resource naming."
  type        = string
  default     = "aws-k8s-platform"
}

variable "environment" {
  description = "Deployment environment (dev, staging, prod)."
  type        = string
  default     = "dev"
}

variable "aws_region" {
  description = "AWS region for deployment."
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "CIDR block for the Multi-AZ VPC."
  type        = string
  default     = "10.20.0.0/16"
}

variable "azs" {
  description = "Availability Zones used for Multi-AZ subnets."
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "single_nat_gateway" {
  description = "FinOps toggle: true saves ~$32/mo in non-prod; false provisions 1 NAT per AZ for prod."
  type        = bool
  default     = true
}

variable "kubernetes_version" {
  description = "Amazon EKS Kubernetes control-plane version."
  type        = string
  default     = "1.31"
}

variable "node_capacity_type" {
  description = "EKS node group capacity type (SPOT for dev FinOps, ON_DEMAND for prod)."
  type        = string
  default     = "SPOT"
}

variable "node_instance_types" {
  description = "EC2 instance types for the EKS managed node group."
  type        = list(string)
  default     = ["t3.medium"]
}

variable "allowed_eks_public_cidrs" {
  description = "Restricted CIDR ranges allowed to reach the EKS public API endpoint (avoid 0.0.0.0/0)."
  type        = list(string)
  default     = ["10.20.0.0/16"]
}
