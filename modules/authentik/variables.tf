variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}

variable "cluster_endpoint" {
  description = "EKS cluster endpoint"
  type        = string
}

variable "cluster_ca_cert" {
  description = "EKS cluster CA certificate"
  type        = string
}

variable "cluster_token" {
  description = "EKS cluster auth token"
  type        = string
  sensitive   = true
}

variable "namespace" {
  description = "Kubernetes namespace for Authentik"
  type        = string
  default     = "authentik"
}

variable "database_name" {
  description = "PostgreSQL database name"
  type        = string
}

variable "database_user" {
  description = "PostgreSQL database user"
  type        = string
}

variable "database_password" {
  description = "PostgreSQL database password"
  type        = string
  sensitive   = true
}
