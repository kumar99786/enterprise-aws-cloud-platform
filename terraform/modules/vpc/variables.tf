
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
}

variable "tags" {
  description = "Common tags for VPC resources"
  type        = map(string)
  default     = {}
}

variable "availability_zones" {
  description = "Availability Zones where subnets will be created"
  type        = list(string)
  default     = []

  validation {
    condition     = length(var.availability_zones) > 0
    error_message = "At least one Availability Zone must be provided."
  }
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets"
  type        = list(string)
  default     = []
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets"
  type        = list(string)
  default     = []
}
