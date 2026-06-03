variable "bucket_name" {
  type        = string
  description = "The name of the S3 bucket"
}

variable "environment_name" {
  type        = string
  description = "The deployment environment (e.g. dev, staging, prod)"
}

variable "versioning_enabled" {
  type        = bool
  description = "Enable versioning for the S3 bucket"
  default     = true
}

variable "force_destroy" {
  type        = bool
  description = "Force destroy bucket even if it contains objects"
  default     = false
}
