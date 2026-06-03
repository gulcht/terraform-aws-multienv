output "default_state_bucket_arn" {
  description = "The ARN of the default state bucket"
  value       = module.default_state_bucket.bucket_arn
}

output "prod_state_bucket_arn" {
  description = "The ARN of the prod state bucket"
  value       = module.prod_state_bucket.bucket_arn
}