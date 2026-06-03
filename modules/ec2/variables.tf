variable "app_name" {
  type    = string
  default = "app-server"
}

variable "instance_type" {
  type    = string
  default = "t2.micro"
}

variable "ami_id" {
  type    = string
  default = "ami-091138d0f0d41ff90"
}

variable "region" {
  type    = string
  default = "ap-southeast-1"
}

variable "environment_name" {
  description = "Deployment environment (dev/staging/production)"
  type        = string
  default     = "dev"
}

variable "vpc_id" {
  description = "ID of the VPC where the resources will be created"
  type        = string
}

variable "subnet_id" {
  description = "ID of the subnet where the EC2 instance will be deployed"
  type        = string
}


variable "key_name" {
  description = "The name of the AWS Key Pair to use"
  type        = string
  default     = "key-pair"
}