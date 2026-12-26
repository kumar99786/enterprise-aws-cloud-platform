output "repository_name" {
  description = "ECR repository name."
  value       = aws_ecr_repository.this.name
}

output "repository_arn" {
  description = "ECR repository ARN."
  value       = aws_ecr_repository.this.arn
}

output "repository_url" {
  description = "ECR repository URL."
  value       = aws_ecr_repository.this.repository_url
}

output "registry_id" {
  description = "AWS registry account ID."
  value       = aws_ecr_repository.this.registry_id
}

output "kms_key_arn" {
  description = "KMS key ARN used for ECR encryption."
  value       = aws_kms_key.ecr.arn
}
