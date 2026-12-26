# ECR Terraform Module

## Overview

This module creates an Amazon Elastic Container Registry (ECR) repository to store Docker container images.

It is designed for use by the enterprise cloud platform CI/CD pipeline.

## Features

- Creates a reusable ECR repository.
- Supports immutable image tags by default.
- Enables image scanning on push.
- Enables AES-256 encryption.
- Configures an image lifecycle policy.
- Supports custom resource tags.
- Prevents force deletion of repositories.

## Inputs

| Variable | Description | Default |
|---|---|---|
| repository_name | ECR repository name | Required |
| image_tag_mutability | Image tag mutability | IMMUTABLE |
| scan_on_push | Enable image scanning on push | true |
| max_image_count | Maximum images to retain | 30 |
| tags | Resource tags | {} |

## Outputs

| Output | Description |
|---|---|
| repository_name | Repository name |
| repository_arn | Repository ARN |
| repository_url | Repository URL |
| registry_id | AWS registry account ID |

## Lifecycle Policy

The lifecycle policy expires images after the repository exceeds the configured image count.

Review retention settings before using this module with production repositories.

## Validation

The module will be checked using Terraform formatting, initialization, validation, TFLint and Checkov.

## Current Status

- Terraform module files created.
- Validation and security scanning pending.
- AWS deployment not performed.
