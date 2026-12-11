locals {
  name_prefix = "${var.project_name}-${var.environment}"
}

module "vpc" {
  source = "./modules/vpc"

  name_prefix        = local.name_prefix
  vpc_cidr           = var.vpc_cidr
  azs                = var.azs
  single_nat_gateway = var.single_nat_gateway
}

module "s3" {
  source = "./modules/s3"

  name_prefix = local.name_prefix
}

module "eks" {
  source = "./modules/eks"

  name_prefix              = local.name_prefix
  cluster_version          = var.kubernetes_version
  private_subnet_ids       = module.vpc.private_subnet_ids
  node_capacity_type       = var.node_capacity_type
  node_instance_types      = var.node_instance_types
  allowed_eks_public_cidrs = var.allowed_eks_public_cidrs
}

module "iam_irsa" {
  source = "./modules/iam_irsa"

  name_prefix       = local.name_prefix
  oidc_provider_arn = module.eks.oidc_provider_arn
  oidc_provider_url = module.eks.oidc_provider_url
  artifacts_bucket  = module.s3.bucket_arn
  artifacts_kms_arn = module.s3.kms_key_arn
}
