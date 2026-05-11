# Authentik Terraform Deployment

This project provides a Terraform configuration for deploying the Authentik application on a Managed Kubernetes Cluster. It includes separate pods for the application and its database, ensuring data persistence and backup strategies.

## Project Structure

```
authentik-terraform-deployment
├── main.tf                # Main Terraform configuration file
├── variables.tf           # Input variables for customization
├── outputs.tf             # Output values after deployment
├── terraform.tfvars       # Variable values for deployment
├── modules
│   ├── k8s-cluster        # Module for Managed Kubernetes Cluster
│   │   └── main.tf        # Kubernetes cluster resources
│   └── authentik          # Module for Authentik application deployment
│       ├── main.tf        # Main Authentik configuration
│       ├── database.tf     # Database deployment configuration
│       └── backup.tf       # Backup strategy configuration
├── README.md              # Project documentation
└── .gitignore             # Git ignore file
```

## Prerequisites

- Terraform installed on your local machine.
- Access to a cloud provider that supports Managed Kubernetes (e.g., AWS, GCP, Azure).
- kubectl installed for managing Kubernetes clusters.

## Setup Instructions

1. Clone the repository:
   ```
   git clone <repository-url>
   cd authentik-terraform-deployment
   ```

2. Update the `terraform.tfvars` file with your desired configuration values, such as cluster name, region, and node size.

3. Initialize Terraform:
   ```
   terraform init
   ```

4. Plan the deployment:
   ```
   terraform plan
   ```

5. Apply the configuration to create the resources:
   ```
   terraform apply
   ```

## Usage

After deployment, you can access the Authentik application using the provided outputs. Ensure that you have the necessary permissions and configurations set up in your cloud provider to manage the Kubernetes resources.

## Backup Strategy

The backup configuration is defined in the `modules/authentik/backup.tf` file. Ensure that you review and customize the backup settings according to your requirements.

## License

This project is licensed under the MIT License. See the LICENSE file for more details.