variable "db_identifier" {
  description = "Unique RDS database identifier."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{0,62}$", var.db_identifier))
    error_message = "Use lowercase letters, numbers and hyphens. The identifier must start with a letter."
  }
}

variable "db_name" {
  description = "Initial PostgreSQL database name."
  type        = string
  default     = "appdb"
}

variable "master_username" {
  description = "RDS master username. The password is managed by AWS Secrets Manager."
  type        = string
  default     = "dbadmin"
}

variable "instance_class" {
  description = "RDS instance class."
  type        = string
  default     = "db.t4g.micro"
}

variable "allocated_storage" {
  description = "Initial database storage in GB."
  type        = number
  default     = 20
}

variable "max_allocated_storage" {
  description = "Maximum storage for automatic storage scaling in GB."
  type        = number
  default     = 100
}

variable "vpc_id" {
  description = "VPC ID where RDS will be deployed."
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs across at least two Availability Zones."
  type        = list(string)

  validation {
    condition     = length(var.private_subnet_ids) >= 2
    error_message = "Provide at least two private subnet IDs."
  }
}

variable "allowed_security_group_ids" {
  description = "Application security groups permitted to connect to PostgreSQL."
  type        = list(string)
  default     = []
}

variable "multi_az" {
  description = "Enable Multi-AZ database deployment."
  type        = bool
  default     = true
}

variable "backup_retention_period" {
  description = "Automated backup retention period in days."
  type        = number
  default     = 7

  validation {
    condition     = var.backup_retention_period >= 1 && var.backup_retention_period <= 35
    error_message = "Backup retention must be between 1 and 35 days."
  }
}

variable "deletion_protection" {
  description = "Protect the database against accidental deletion."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags applied to RDS resources."
  type        = map(string)
  default     = {}
}
