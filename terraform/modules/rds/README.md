# RDS PostgreSQL Terraform Module

## Overview

This module creates an Amazon RDS PostgreSQL database for the enterprise cloud platform.

It is designed to provide a secure and reusable database configuration for application environments.

## Features

- Creates an Amazon RDS PostgreSQL instance.
- Uses private database subnets.
- Disables public accessibility.
- Restricts database access to approved application security groups.
- Encrypts database storage using AWS KMS.
- Enables KMS automatic key rotation.
- Manages the master password through AWS Secrets Manager.
- Supports automated backups.
- Supports Multi-AZ deployment.
- Enables deletion protection by default.
- Supports automatic storage scaling.
- Enables automatic minor version upgrades.

## Input Variables

| Variable | Description | Default |
|---|---|---|
| db_identifier | Unique database identifier | Required |
| db_name | Initial database name | appdb |
| master_username | Master username | dbadmin |
| instance_class | RDS instance class | db.t4g.micro |
| allocated_storage | Initial storage in GB | 20 |
| max_allocated_storage | Maximum storage in GB | 100 |
| vpc_id | VPC ID | Required |
| private_subnet_ids | Private subnet IDs | Required |
| allowed_security_group_ids | Approved application security groups | [] |
| multi_az | Enable Multi-AZ | false |
| backup_retention_period | Backup retention in days | 7 |
| deletion_protection | Prevent accidental deletion | true |
| tags | Resource tags | {} |

## Outputs

- Database identifier
- Database endpoint
- Database hostname
- Database port
- Database ARN
- KMS key ARN
- Security group ID
- DB subnet group name
- Master user secret ARN

## Security

The module uses private subnets, disables public accessibility, restricts inbound PostgreSQL traffic to approved security groups, and encrypts database storage using KMS.

The master password is managed by AWS Secrets Manager rather than supplied as a Terraform input.

## Backup and Availability

Automated backups are enabled with a configurable retention period.

Multi-AZ deployment can be enabled for higher availability.

The default Multi-AZ setting is disabled.

## Validation

The module will be checked using:

- Terraform fmt
- Terraform init
- Terraform validate
- TFLint
- Checkov

## Current Status

- Terraform module files created.
- Local validation pending.
- Security scanning pending.
- AWS deployment not performed.
