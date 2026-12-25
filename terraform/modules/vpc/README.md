
# AWS VPC Terraform Module

## Overview

This module creates a reusable AWS Virtual Private Cloud (VPC) with public and private subnets across multiple Availability Zones.

It is designed to support enterprise cloud infrastructure and application workloads.

## Features

- VPC creation with DNS support.
- Public and private subnet creation.
- Multi-AZ subnet configuration.
- Internet Gateway.
- Public route table and internet routing.
- Private route tables.
- Optional NAT Gateway support.
- Resource tagging.
- Terraform input validation.
- Reusable module outputs.

## Architecture

The module supports the following network layout:

- One VPC.
- Two or more Availability Zones.
- Public subnets across the selected AZs.
- Private subnets across the selected AZs.
- One Internet Gateway.
- Separate route tables for public and private subnets.
- Optional NAT Gateway in each public subnet.

## Module Structure

```text
vpc/
├── main.tf
├── variables.tf
├── outputs.tf
├── versions.tf
├── README.md
└── examples/
    └── basic/
        ├── main.tf
        └── outputs.tf
```

## Usage

Refer to the basic example:

`examples/basic/`

The example demonstrates how to call this module with two Availability Zones and four subnets.

## Input Variables

| Variable | Description | Type | Default |
|---|---|---|---|
| vpc_name | VPC name | string | Required |
| vpc_cidr | VPC CIDR block | string | Required |
| tags | Common resource tags | map(string) | {} |
| availability_zones | Availability Zones | list(string) | Required |
| public_subnet_cidrs | Public subnet CIDRs | list(string) | Required |
| private_subnet_cidrs | Private subnet CIDRs | list(string) | Required |
| enable_nat_gateway | Enable NAT Gateways | bool | false |

## Outputs

- vpc_id
- vpc_cidr_block
- vpc_arn
- public_subnet_ids
- private_subnet_ids
- public_route_table_id
- private_route_table_ids
- internet_gateway_id
- nat_gateway_ids
- nat_gateway_public_ips

## NAT Gateway Configuration

NAT Gateway creation is disabled by default to avoid unnecessary AWS charges.

Set `enable_nat_gateway = true` to create one NAT Gateway per public subnet.

This option incurs additional AWS charges.

## Validation

The module requires at least two Availability Zones.

The number of public and private subnet CIDR blocks must match the number of Availability Zones.

## Security Considerations

- Public and private subnets use separate route tables.
- Private subnets do not have a direct route to the Internet Gateway.
- NAT Gateway support is optional.
- AWS credentials must not be stored in Terraform code.
- Use appropriate security groups and network access controls.

## Current Status

**Status: Development – Not deployed to AWS.**

The module structure and Terraform configuration have been documented.

Terraform formatting, validation, and deployment testing are pending.

