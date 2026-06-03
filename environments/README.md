# Environments Configuration Guide (terraform.tfvars)

Each subdirectory in this directory represents a separate deployment environment. Because `terraform.tfvars` files contain environment-specific settings (and potentially secrets), they are ignored by Git. 

You must manually create `terraform.tfvars` inside each folder before deploying. Use the guides below to set up your configurations.

---

## 1. S3 Bootstrap Workspace (`environments/s3/`)
This workspace provisions the S3 buckets used to host remote states. Create `environments/s3/terraform.tfvars` with:

```hcl
region                    = "ap-southeast-1"
default_state_bucket_name = "yourname-default-terraform-state-bucket"  # Must be globally unique in AWS
prod_state_bucket_name    = "yourname-prod-terraform-state-bucket"     # Must be globally unique in AWS
```

---

## 2. Infrastructure Workspaces (`dev/`, `staging/`, `prod/`)
These workspaces deploy the actual network and server instances. Create `terraform.tfvars` inside the respective folder with:

### Development (`environments/dev/terraform.tfvars`)
```hcl
region           = "ap-southeast-1"
ami_id           = "ami-091138d0f0d41ff90"
vpc_cidr         = "10.0.0.0/16"
subnet_cidr      = "10.0.1.0/24"
environment_name = "dev"
app_name         = "app-server"
key_name         = "dev-key-pair"
```

### Staging (`environments/staging/terraform.tfvars`)
```hcl
region           = "ap-southeast-1"
ami_id           = "ami-091138d0f0d41ff90"
vpc_cidr         = "10.10.0.0/16"
subnet_cidr      = "10.10.1.0/24"
environment_name = "staging"
app_name         = "app-server"
key_name         = "dev-key-pair"
```

### Production (`environments/prod/terraform.tfvars`)
```hcl
region           = "ap-southeast-1"
ami_id           = "ami-091138d0f0d41ff90"
vpc_cidr         = "10.20.0.0/16"
subnet_cidr      = "10.20.1.0/24"
environment_name = "prod"
app_name         = "app-server"
key_name         = "prod-key-pair"
```
