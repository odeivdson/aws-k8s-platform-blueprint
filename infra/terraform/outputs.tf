output "vpc_id" {
  value = module.vpc.vpc_id
}

output "private_subnet_ids" {
  value = module.vpc.private_subnet_ids
}

output "s3_artifacts_bucket" {
  value = module.s3.bucket_id
}

output "eks_cluster_name" {
  value = module.eks.cluster_name
}

output "eks_oidc_provider_arn" {
  value = module.eks.oidc_provider_arn
}

output "platform_app_irsa_role_arn" {
  value = module.iam_irsa.platform_app_role_arn
}

output "alb_controller_irsa_role_arn" {
  value = module.iam_irsa.alb_controller_role_arn
}
