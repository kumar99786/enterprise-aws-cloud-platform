
# AWS IAM Terraform Module

## Overview

This module creates reusable AWS IAM roles using Terraform.

It follows a least-privilege approach and supports configurable trust policies, permissions boundaries, and managed policy attachments.

## Objectives

- Create reusable IAM roles.
- Configure role trust relationships.
- Support IAM permissions boundaries.
- Attach AWS managed policies.
- Apply common resource tags.
- Provide role details through Terraform outputs.

## Module Structure

```text
iam/
├── main.tf
├── variables.tf
├── outputs.tf
├── versions.tf
└── README.md
```

## Features

### IAM Role

Creates an IAM role with configurable:

- Role name
- Role description
- Trust policy
- Maximum session duration
- Permissions boundary

### Managed Policy Attachments

Supports attaching multiple AWS managed policies through a Terraform `for_each` expression.

### Security

- No hardcoded AWS credentials.
- Configurable trust policy.
- Optional permissions boundary.
- No administrator policy attached by default.
- Supports common resource tags.

## Input Variables

| Variable | Description |
|---|---|
| role_name | IAM role name |
| role_description | IAM role description |
| assume_role_policy | Trust policy in JSON format |
| max_session_duration | Maximum session duration |
| permissions_boundary | Optional permissions boundary ARN |
| managed_policy_arns | Managed policy ARNs |
| tags | Common resource tags |

## Outputs

- role_name
- role_arn
- role_id
- role_unique_id

## Usage

Example:

```hcl
module "application_iam_role" {
  source = "../../modules/iam"

  role_name        = "enterprise-application-role"
  role_description = "IAM role for enterprise application"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })

  managed_policy_arns = []

  tags = {
    Environment = "dev"
    Project     = "enterprise-aws-cloud-platform"
    ManagedBy   = "Terraform"
  }
}
```

This example defines an EC2 trust relationship. It does not attach application permissions.

## Validation

The module will be checked using:

- terraform fmt
- terraform validate
- TFLint
- Checkov

## Implementation Status

**Status:** Terraform module code created.

AWS deployment and integration testing are pending.
