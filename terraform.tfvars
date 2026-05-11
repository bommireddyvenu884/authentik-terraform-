cluster_name = "authentik-cluster"
region = "us-west-2"
node_size = "t3.medium"
node_count = 3

database_name = "authentik_db"
database_user = "authentik_user"
database_password = "secure_password"
database_storage_size = "10Gi"

backup_schedule = "0 2 * * *"  # Daily at 2 AM
backup_storage_class = "standard"