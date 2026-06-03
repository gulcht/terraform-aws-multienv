variable "region" {
  type        = string
  description = "AWS Region to create backend resources"
}

variable "default_state_bucket_name" {
  type        = string
  description = "The name of the shared S3 bucket for dev/staging state"
}

variable "prod_state_bucket_name" {
  type        = string
  description = "The name of the S3 bucket for prod state"
}

