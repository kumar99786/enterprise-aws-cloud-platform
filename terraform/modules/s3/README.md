
# S3 Terraform Module

## Overview

This module creates an Amazon S3 bucket with security and data protection settings for the enterprise cloud platform.

The module is designed to provide a reusable and consistent way to create S3 buckets across different environments.

## Features

- Creates an Amazon S3 bucket.
- Enables S3 versioning by default.
- Enables server-side encryption using SSE-S3 (AES-256).
- Blocks all forms of public access.
- Enforces bucket-owner object ownership.
- Supports configurable object lifecycle expiration.
- Prevents accidental bucket deletion through `force_destroy = false`.
- Supports custom resource tags.

## Module Structure

```text
s3/
├── main.tf
├── variables.tf
├── outputs.tf
├── versions.tf
└── README.md
```

## Input Variables

| Variable | Description | Default |
|---|---|---|
| bucket_name | Globally unique S3 bucket name | Required |
| enable_versioning | Enables or suspends bucket versioning | true |
| lifecycle_expiration_days | Number of days before current objects expire | 365 |
| tags | Tags applied to the S3 bucket | {} |

## Outputs

| Output | Description |
|---|---|
| bucket_id | S3 bucket name |
| bucket_arn | S3 bucket ARN |
| bucket_domain_name | S3 bucket regional domain name |
| bucket_region | AWS region of the bucket |
| bucket_versioning_status | Current versioning status |

## Security Configuration

The module applies the following security settings:

- Public access is blocked at the bucket level.
- Server-side encryption is enabled using AES-256.
- Bucket ownership controls are set to `BucketOwnerEnforced`.
- Versioning is enabled by default.
- Bucket deletion protection is supported through `force_destroy = false`.

## Lifecycle Management

The module supports automatic expiration of current objects after a configurable number of days.

The default expiration period is 365 days.

**Important:** This lifecycle rule does not configure expiration of noncurrent object versions. A separate lifecycle rule may be required to manage older versions.

Review lifecycle settings carefully before using them with production data.

## Validation

The module will be checked using:

- `terraform fmt`
- `terraform init`
- `terraform validate`
- TFLint
- Checkov

## Current Status

- S3 module Terraform files created.
- Documentation created.
- Terraform validation pending.
- Security scanning pending.
- AWS deployment not performed.
