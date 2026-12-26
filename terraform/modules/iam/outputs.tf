
# --------------------------------------------------
# IAM Role Outputs
# --------------------------------------------------

output "role_name" {
  description = "Name of the created IAM role"
  value       = aws_iam_role.this.name
}

output "role_arn" {
  description = "ARN of the created IAM role"
  value       = aws_iam_role.this.arn
}

output "role_id" {
  description = "Unique ID of the created IAM role"
  value       = aws_iam_role.this.id
}

output "role_unique_id" {
  description = "Unique identifier assigned by AWS to the IAM role"
  value       = aws_iam_role.this.unique_id
}
