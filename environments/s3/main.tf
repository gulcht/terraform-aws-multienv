terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.region
}

# 1. S3 bucket for dev and staging remote state (default)
module "default_state_bucket" {
  source             = "../../modules/s3"
  bucket_name        = var.default_state_bucket_name
  environment_name   = "default"
  versioning_enabled = true
  force_destroy      = true
}

# 2. S3 bucket for prod remote state (prod)
module "prod_state_bucket" {
  source             = "../../modules/s3"
  bucket_name        = var.prod_state_bucket_name
  environment_name   = "prod"
  versioning_enabled = true
  force_destroy      = true
}

