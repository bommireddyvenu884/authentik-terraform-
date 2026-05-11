variable "cluster_name" {
  description = "The name of the Kubernetes cluster"
  type        = string
  default     = "authentik-cluster"
}

variable "region" {
  description = "The AWS region where resources will be created"
  type        = string
  default     = "us-west-2"
}

variable "node_size" {
  description = "The EC2 instance type for Kubernetes worker nodes"
  type        = string
  default     = "t3.medium"
}

variable "node_count" {
  description = "The number of nodes in the EKS cluster"
  type        = number
  default     = 3
}

variable "namespace" {
  description = "Kubernetes namespace for Authentik"
  type        = string
  default     = "authentik"
}

variable "database_name" {
  description = "Name of the PostgreSQL database"
  type        = string
  default     = "authentik_db"
}

variable "database_user" {
  description = "Username for the PostgreSQL database"
  type        = string
  default     = "authentik_user"
}

variable "database_password" {
  description = "Password for the PostgreSQL database"
  type        = string
  sensitive   = true
  default     = "secure_password"
}

variable "database_storage_size" {
  description = "The size of the persistent storage for the database"
  type        = string
  default     = "10Gi"
}

variable "backup_schedule" {
  description = "The schedule for backups in cron format"
  type        = string
  default     = "0 2 * * *"
}

variable "tags" {
  description = "Tags to apply to AWS resources"
  type        = map(string)
  default = {
    Environment = "production"
    Project     = "authentik"
  }
}