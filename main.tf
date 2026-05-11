terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.20"
    }
  }
}

provider "aws" {
  region = var.region
}

module "k8s_cluster" {
  source              = "./modules/k8s-cluster"
  cluster_name       = var.cluster_name
  region             = var.region
  node_size          = var.node_size
  node_count         = var.node_count
  tags               = var.tags
}

module "authentik" {
  source              = "./modules/authentik"
  cluster_name       = module.k8s_cluster.cluster_name
  cluster_endpoint   = module.k8s_cluster.endpoint
  cluster_ca_cert    = module.k8s_cluster.ca_certificate
  cluster_token      = module.k8s_cluster.auth_token
  namespace          = var.namespace
  database_name      = var.database_name
  database_user      = var.database_user
  database_password  = var.database_password
}