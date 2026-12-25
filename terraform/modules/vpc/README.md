# AWS VPC Terraform Module

## Overview

This module creates a reusable AWS Virtual Private Cloud (VPC) foundation for the enterprise cloud platform.

The VPC provides network isolation for application and infrastructure resources.

## Objectives

- Create a custom VPC.
- Configure public and private subnets across multiple Availability Zones.
- Configure Internet Gateway connectivity.
- Configure route tables and subnet associations.
- Support optional NAT Gateway configuration.
- Enable DNS resolution and DNS hostnames.

## Network Design

| Component | Planned Configuration |
|---|---|
| VPC CIDR | 10.20.0.0/16 |
| Availability Zones | 2 |
| Public Subnets | 2 |
| Private Subnets | 2 |
| Internet Gateway | Enabled |
| NAT Gateway | Optional |
| DNS Support | Enabled |

## Module Structure

```text
vpc/
├── main.tf
├── variables.tf
├── outputs.tf
├── versions.tf
└── README.md
```

## Design Considerations

- Subnets will be distributed across two Availability Zones.
- Public subnets will support internet-facing resources.
- Private subnets will host application workloads.
- NAT Gateway will remain optional to control AWS costs.
- Network CIDR ranges will be configurable through input variables.
- The module will be reusable across development, QA, and production environments.

## Implementation Status

**Status:** Documentation created. Terraform resources are not yet implemented or deployed.
