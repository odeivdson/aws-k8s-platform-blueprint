variable "name_prefix" {
  type = string
}

variable "cluster_version" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "node_capacity_type" {
  type = string
}

variable "node_instance_types" {
  type = list(string)
}

variable "allowed_eks_public_cidrs" {
  type = list(string)
}
