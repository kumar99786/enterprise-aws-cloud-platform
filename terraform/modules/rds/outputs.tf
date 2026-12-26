output "db_identifier" {
  description = "RDS database identifier."
  value       = aws_db_instance.this.identifier
}

output "db_endpoint" {
  description = "RDS database endpoint including port."
  value       = aws_db_instance.this.endpoint
}

output "db_address" {
  description = "RDS database hostname."
  value       = aws_db_instance.this.address
}

output "db_port" {
  description = "RDS PostgreSQL port."
  value       = aws_db_instance.this.port
}

output "db_arn" {
  description = "RDS database ARN."
  value       = aws_db_instance.this.arn
}

output "kms_key_arn" {
  description = "KMS key ARN used for database encryption."
  value       = aws_kms_key.rds.arn
}

output "security_group_id" {
  description = "RDS security group ID."
  value       = aws_security_group.this.id
}

output "db_subnet_group_name" {
  description = "RDS subnet group name."
  value       = aws_db_subnet_group.this.name
}

output "master_user_secret_arn" {
  description = "Secrets Manager ARN containing the managed database credentials."
  value       = aws_db_instance.this.master_user_secret[0].secret_arn
  sensitive   = true
}
