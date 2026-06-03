terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  backend "s3" {
    bucket         = "asheq-default-terraform-state-bucket-99"
    key            = "environments/staging/terraform.tfstate"
    region         = "ap-southeast-1"
    encrypt        = true
  }
}

provider "aws" {
  region = var.region
}

module "vpc" {
  source           = "../../modules/vpc"
  vpc_cidr         = var.vpc_cidr
  subnet_cidr      = var.subnet_cidr
  environment_name = var.environment_name
  region           = var.region
}

module "ec2" {
  source           = "../../modules/ec2"
  app_name         = var.app_name
  environment_name = var.environment_name
  instance_type    = "t2.micro"
  ami_id           = var.ami_id
  region           = var.region
  vpc_id           = module.vpc.vpc_id
  subnet_id        = module.vpc.subnet_id
  key_name         = var.key_name
}
