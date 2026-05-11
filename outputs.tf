output "k8s_cluster_endpoint" {
  value       = module.k8s_cluster.endpoint
  description = "EKS cluster endpoint"
}

output "k8s_cluster_name" {
  value       = module.k8s_cluster.cluster_name
  description = "EKS cluster name"
}

output "eks_cluster_arn" {
  value       = "arn:aws:eks:${var.region}:account:cluster/${module.k8s_cluster.cluster_name}"
  description = "ARN of the EKS cluster"
}