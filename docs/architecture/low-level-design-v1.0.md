# Low-Level Design

## Enterprise AWS Cloud-Native Platform Engineering

| Document Attribute | Details |
|---|---|
| Document Name | Low-Level Design |
| Project | Enterprise AWS Cloud-Native Platform Engineering |
| Version | 1.0 |
| Status | Proposed Technical Design |
| Related Documents | Project Charter v1.0; Business and Technical Requirements v1.0; High-Level Architecture Design v1.0 |
| Cloud Provider | Amazon Web Services |

---

## 1. Purpose

This document describes the proposed technical design of the Enterprise AWS Cloud-Native Platform.

It provides implementation-level details for the cloud network, account structure, application hosting, security boundaries, infrastructure automation and deployment workflows.

This is a target design. The configurations and network ranges described here are proposed values and have not yet been deployed or validated in a live AWS environment.

## 2. Design Principles

The platform will follow these principles:

- Separate production and non-production workloads.
- Use private subnets for application and database workloads.
- Apply least-privilege access.
- Design for multiple Availability Zones.
- Use reusable Terraform modules.
- Automate application delivery through Jenkins.
- Use GitOps for Kubernetes deployment management.
- Centralise logging and monitoring where appropriate.
- Consider AWS service costs before deployment.

## 3. AWS Account Design

The proposed AWS account structure is:

| Account | Primary Responsibility |
|---|---|
| Management | AWS Organisation administration |
| Security | Security administration and monitoring |
| Log Archive | Central audit log storage |
| Development | Development workloads |
| Staging | Integration and pre-production workloads |
| Production | Production workloads |

AWS Organizations will manage the accounts.

AWS Control Tower will provide the proposed landing-zone governance foundation.

IAM Identity Center will provide workforce access through permission sets.

Service Control Policies will be used to establish organisation-level permission boundaries.

Actual account provisioning will depend on the availability and cost approval of an AWS environment.

## 4. Network Design

### 4.1 VPC Configuration

The proposed primary application VPC uses the following example configuration:

| Attribute | Proposed Value |
|---|---|
| VPC Name | platform-primary-vpc |
| CIDR Block | 10.20.0.0/16 |
| DNS Support | Enabled |
| DNS Hostnames | Enabled |
| Availability Zones | Two |
| Network Segmentation | Public, Private Application and Private Data |

The CIDR range is an initial design example. It must be checked against existing corporate and connected network ranges before implementation.

### 4.2 Subnet Allocation

| Subnet | Availability Zone | CIDR | Purpose |
|---|---|---|---|
| Public-A | AZ-A | 10.20.0.0/24 | Public load balancer and network access |
| Public-B | AZ-B | 10.20.1.0/24 | Public load balancer and network access |
| Application-A | AZ-A | 10.20.16.0/20 | Private application workloads |
| Application-B | AZ-B | 10.20.32.0/20 | Private application workloads |
| Data-A | AZ-A | 10.20.48.0/24 | Private database resources |
| Data-B | AZ-B | 10.20.49.0/24 | Private database resources |

The AZ-A and AZ-B labels are logical placeholders. Actual Availability Zone identifiers will be selected during deployment.

Additional address space will remain reserved for future expansion.

### 4.3 Internet Connectivity

The proposed network components include:

- Internet Gateway attached to the VPC.
- Public route tables associated with public subnets.
- NAT Gateway connectivity for private workloads that require outbound internet access.
- VPC endpoints for supported AWS services where appropriate.

For a production design, NAT Gateway availability and cost will be evaluated carefully. A NAT Gateway per Availability Zone can improve availability but increases cost.

### 4.4 Routing Design

| Route Table | Destination | Target |
|---|---|---|
| Public Route Table | VPC CIDR | Local |
| Public Route Table | 0.0.0.0/0 | Internet Gateway |
| Private Application Route Table | VPC CIDR | Local |
| Private Application Route Table | 0.0.0.0/0 | NAT Gateway, if configured |
| Private Data Route Table | VPC CIDR | Local |

Database subnets will not have a direct route to the internet.

## 5. Security Group Design

Security groups will control traffic between application components.

| Security Group | Inbound Traffic | Source |
|---|---|---|
| ALB Security Group | HTTPS 443 | Approved external sources |
| Application Security Group | Application port | ALB Security Group |
| Database Security Group | PostgreSQL 5432 | Application Security Group |
| Management Access | Approved management traffic | Approved administrative sources |

Direct public access to the database will not be permitted.

Administrative access will use controlled identity and access mechanisms rather than unrestricted inbound access.

Exact ports and rules will be confirmed against the selected application and infrastructure configuration.

## 6. Application Hosting Design

### 6.1 Container Platform

Amazon EKS is the proposed Kubernetes hosting platform.

The cluster will use private worker-node networking.

The Kubernetes design will include:

- Separate namespaces for application services.
- Deployments for application workloads.
- Services for internal communication.
- Ingress for external application traffic.
- ConfigMaps for non-sensitive configuration.
- Secrets integration for sensitive values.
- Resource requests and limits.
- Liveness and readiness probes.
- Horizontal Pod Autoscaling where justified.

### 6.2 Application Services

The planned application services are:

| Service | Responsibility |
|---|---|
| User Service | User profile and account operations |
| Product Service | Product information |
| Order Service | Order creation and management |
| Payment Service | Simulated payment workflow |
| Inventory Service | Inventory tracking |
| Notification Service | Application notifications |

The services will be introduced incrementally.

The initial application implementation will use React, Python FastAPI and PostgreSQL.

Payment functionality will remain simulated.

## 7. Database Design

Amazon RDS for PostgreSQL is the proposed managed database service.

The database will operate in private subnets.

The detailed database design will consider:

- Database availability.
- Backup retention.
- Encryption at rest.
- Encryption in transit.
- Database credentials management.
- Connection limits.
- Monitoring.
- Recovery procedures.

A Multi-AZ deployment is the proposed production target, subject to cost and workload requirements.

Database schemas and service-level data ownership will be documented as the application evolves.

## 8. Container Registry Design

Amazon ECR will be used as the proposed container image registry.

The image workflow will include:

1. Build the application image.
2. Apply a consistent image tag.
3. Scan the image for vulnerabilities.
4. Publish the approved image to ECR.
5. Reference the image in Kubernetes deployment configuration.

Production deployments will use controlled image promotion rather than relying on mutable latest tags.

## 9. CI/CD Design

Jenkins will provide the primary CI/CD pipeline.

The proposed pipeline stages are:

1. GitHub source checkout.
2. Code linting.
3. Unit testing.
4. Static code analysis.
5. Dependency scanning.
6. Secret scanning.
7. Docker image build.
8. Container vulnerability scanning.
9. Image publishing.
10. Deployment promotion.
11. Application health verification.

AWS credentials will be managed through secure credential mechanisms.

Secrets will not be stored directly in source code or pipeline files.

## 10. GitOps Design

Argo CD will manage the desired Kubernetes application state from Git.

Application deployment configuration will be maintained in version-controlled repositories.

Changes will be reviewed before promotion to higher environments.

Argo CD will reconcile the approved desired state with the Kubernetes environment.

## 11. Identity and Access Design

The proposed access model includes:

- IAM Identity Center for workforce access.
- Permission sets for job responsibilities.
- IAM roles for AWS services.
- Kubernetes RBAC for cluster access.
- Least-privilege policies.
- Separation of administrative and workload permissions.

Long-lived access keys will be avoided where an appropriate role-based access mechanism is available.

## 12. Secrets and Encryption

The platform will use AWS KMS for encryption key management where applicable.

Secrets Manager or Systems Manager Parameter Store will be selected based on the secret or configuration requirement.

Sensitive configuration will not be committed to GitHub.

Data protection will include encryption at rest and TLS for data in transit.

## 13. Monitoring and Logging

The monitoring design will consider:

| Tool | Purpose |
|---|---|
| CloudWatch | AWS infrastructure monitoring |
| Prometheus | Metrics collection |
| Grafana | Dashboards |
| Loki | Log aggregation |
| OpenTelemetry | Application telemetry |

Centralised audit logging will be designed separately from application logging.

Alerts will be introduced for availability, resource utilisation, application errors and operational failures.

## 14. Backup and Disaster Recovery

The design will consider:

- Database backups.
- Backup retention policies.
- Recovery testing.
- Cross-Region backup requirements.
- Infrastructure recreation using Terraform.
- Application redeployment using CI/CD and GitOps.
- DNS recovery and traffic redirection.

Recovery objectives will be confirmed through business requirements and tested recovery procedures.

A secondary Region is part of the target disaster recovery design, not an assumed existing deployment.

## 15. Terraform Implementation Structure

The proposed repository structure for infrastructure code is:

```text
terraform/
├── modules/
│   ├── networking/
│   ├── iam/
│   ├── ecr/
│   ├── eks/
│   ├── rds/
│   └── monitoring/
│
├── environments/
│   ├── dev/
│   ├── staging/
│   └── prod/
│
└── README.md
```

Reusable modules will separate common infrastructure logic from environment-specific configuration.

Remote state storage and state locking will be configured when an AWS environment is available.

## 16. Cost Considerations

The following services require cost evaluation before deployment:

- Amazon EKS.
- EC2 worker nodes.
- NAT Gateways.
- Application Load Balancers.
- Amazon RDS.
- CloudWatch log ingestion and retention.
- Cross-Region replication.
- Backup storage.

The project will prioritise design, Terraform validation and free or temporary testing environments until paid AWS deployment is approved.

## 17. Implementation Status

| Area | Current Status |
|---|---|
| Account architecture | Design-only |
| VPC and subnet design | Design-only |
| Security group design | Design-only |
| EKS architecture | Design-only |
| Database architecture | Design-only |
| CI/CD architecture | Design-only |
| GitOps architecture | Design-only |
| Monitoring architecture | Design-only |
| Disaster recovery architecture | Design-only |

Implementation status will be updated only after actual implementation and supporting validation evidence are available.

---

**Document End**
