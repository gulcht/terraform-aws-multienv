variable "vpc_cidr" {
  type        = string
  description = "The CIDR block for the VPC"
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  type        = string
  description = "The CIDR block for the subnet"
  default     = "10.0.1.0/24"
}

variable "environment_name" {
  type        = string
  description = "The environment name (e.g. dev, staging, prod)"
}

variable "region" {
  type        = string
  description = "The AWS region"
  default     = "ap-southeast-1"
}
