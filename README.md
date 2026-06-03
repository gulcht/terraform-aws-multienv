# Terraform AWS Multi-Environment Infrastructure

This repository provisions a multi-environment AWS infrastructure (`dev`, `staging`, `prod`) using reusable Terraform modules for VPC and EC2.

---

## Directory Structure

```
├── .gitignore
├── README.md
├── modules/
│   ├── ec2/              # Reusable EC2 Instance Module
│   └── vpc/              # Reusable VPC Network Module
│   └── s3/               # Reusable S3 Bucket Module
└── environments/
    ├── s3/               # Bootstrap environment to create remote state buckets
    ├── dev/              # Development environment configurations
    ├── staging/          # Staging environment configurations
    └── prod/             # Production environment configurations
```

---

## Prerequisites

### 1. Installed Tools
You must have the following tools installed on your local system:
* **Terraform CLI** (v1.5.0 or newer recommended)
* **AWS CLI**

### 2. IAM User & Group Configuration
Terraform requires AWS credentials to provision resources.
1. Create a **User Group** on AWS IAM Console (e.g. `terraform-operators`) with policies allowing S3 and EC2 management (e.g., `AmazonEC2FullAccess` and `AmazonS3FullAccess`).
2. Create an **IAM User** (e.g., `terraform-user`) and add them to this group.
3. Generate and copy the **Access Key ID** and **Secret Access Key** for this user.
4. Open your terminal and run `aws configure` to save these credentials:
   ```bash
   aws configure
   # Enter your Access Key ID, Secret Access Key, region (e.g., ap-southeast-1), and default output format.
   ```

### 3. SSH Key Pairs
Before running Terraform, you must manually create two SSH Key Pairs on the AWS Web UI Console (under EC2 > Key Pairs) and download their `.pem` files:
1. **`dev-key-pair`**: Used by the `dev` and `staging` environments.
2. **`prod-key-pair`**: Used by the `prod` environment.

---

## Getting Started: Deployment Order

> [!IMPORTANT]
> You **must** deploy the S3 backend buckets first before initializing `dev`, `staging`, or `prod`, as those environments rely on these S3 buckets to store their remote state.

### Step 1: Bootstrap the S3 Remote State Buckets
First, navigate to the `environments/s3` directory. This directory runs on a local backend to provision the remote state buckets.

1. Navigate to the S3 workspace:
   ```bash
   cd environments/s3
   ```
2. Open `terraform.tfvars` and edit the bucket names to be globally unique:
   ```hcl
   region                    = "ap-southeast-1"
   default_state_bucket_name = "yourname-default-terraform-state-bucket"
   prod_state_bucket_name    = "yourname-prod-terraform-state-bucket"
   ```
3. Initialize and deploy:
   ```bash
   terraform init
   terraform apply
   ```

### Step 2: Deploy Environments (`dev`, `staging`, or `prod`)
Once the S3 buckets are successfully created on AWS, you can deploy any of your environments.

1. Navigate to the desired environment (e.g., `dev`):
   ```bash
   cd ../dev
   ```
2. Update the `bucket` fields in the `backend "s3"` block in `main.tf` to match your unique S3 state buckets created in Step 1.
3. Open `terraform.tfvars` to customize your variables (such as CIDR blocks and application names).
4. Initialize, preview, and deploy:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

---

## Connecting to EC2 Instances (SSH)
After applying, Terraform will output the public IP of your EC2 instance. Connect to it using your downloaded key pair:

```bash
# Set secure permission on the private key file
chmod 400 /path/to/key-pair.pem

# SSH into the Ubuntu instance
ssh -i "/path/to/key-pair.pem" ubuntu@<INSTANCE_PUBLIC_IP>
```

### Example:
```bash
chmod 400 prod-key-pair.pem
ssh -i prod-key-pair.pem ubuntu@18.138.124.12
```
