
# --------------------------------------------------
# IAM Role Variables
# --------------------------------------------------

variable "role_name" {
  description = "Name of the IAM role"
  type        = string
}

variable "role_description" {
  description = "Description of the IAM role"
  type        = string
  default     = "IAM role managed by Terraform"
}

variable "assume_role_policy" {
  description = "IAM role trust policy in JSON format"
  type        = string
}

variable "max_session_duration" {
  description = "Maximum session duration in seconds"
  type        = number
  default     = 3600

  validation {
    condition = (
      var.max_session_duration >= 3600 &&
      var.max_session_duration <= 43200
    )
    error_message = "Session duration must be between 3600 and 43200 seconds."
  }
}

variable "permissions_boundary" {
  description = "Optional IAM permissions boundary policy ARN"
  type        = string
  default     = null
}

variable "managed_policy_arns" {
  description = "List of AWS managed policy ARNs to attach"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Common tags for IAM resources"
  type        = map(string)
  default     = {}
}
