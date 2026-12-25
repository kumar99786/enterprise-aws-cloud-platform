# Enterprise AWS Cloud-Native Platform — Architecture Diagram

## 1. Document Information

| Attribute | Details |
|---|---|
| Document | High-Level Architecture Diagram |
| Project | Enterprise AWS Cloud-Native Platform Engineering |
| Version | 1.0 |
| Status | Proposed Target Architecture |
| Related Document | High-Level Architecture Design v1.0 |

## 2. Architecture Overview

The following diagram represents the proposed target architecture. It describes the intended relationships between application users, AWS infrastructure, application workloads, CI/CD, security and monitoring.

**Note:** This is a target design. It does not indicate that the AWS infrastructure has already been deployed.

## 3. Platform Architecture

```mermaid
flowchart TB
    U["Customers and Administrators"]

    subgraph AWS["AWS Cloud Environment"]
        DNS["Route 53"]
        EDGE["CloudFront and AWS WAF"]
        ALB["Application Load Balancer"]

        subgraph VPC["Application VPC"]
            subgraph AZ1["Availability Zone 1"]
                EKS1["EKS Application Workloads"]
            end

            subgraph AZ2["Availability Zone 2"]
                EKS2["EKS Application Workloads"]
            end

            DB["Amazon RDS PostgreSQL"]
            CACHE["Redis - Optional"]
            QUEUE["SQS / SNS / EventBridge"]
        end

        ECR["Amazon ECR"]
        CW["CloudWatch"]
        KMS["AWS KMS"]
        SECRETS["Secrets Manager / Parameter Store"]
    end

    U --> DNS
    DNS --> EDGE
    EDGE --> ALB
    ALB --> EKS1
    ALB --> EKS2

    EKS1 --> DB
    EKS2 --> DB
    EKS1 --> CACHE
    EKS2 --> CACHE
    EKS1 --> QUEUE
    EKS2 --> QUEUE

    ECR --> EKS1
    ECR --> EKS2

    EKS1 --> CW
    EKS2 --> CW
    DB --> CW

    KMS -. Encryption .-> DB
    SECRETS -. Credentials .-> EKS1
    SECRETS -. Credentials .-> EKS2

    subgraph DELIVERY["CI/CD and GitOps"]
        GH["GitHub Source Repository"]
        JENKINS["Jenkins CI/CD"]
        ARGO["Argo CD"]
    end

    GH --> JENKINS
    JENKINS --> ECR
    GH --> ARGO
    ARGO --> EKS1
    ARGO --> EKS2

    subgraph GOVERNANCE["AWS Governance and Security"]
        ORG["AWS Organizations"]
        CT["AWS Control Tower"]
        ID["IAM Identity Center"]
        LOG["Centralised Audit Logging"]
    end

    CT --> ORG
    ID --> ORG
    ORG --> LOG
```

## 4. Architecture Components

| Layer | Components | Responsibility |
|---|---|---|
| User access | Route 53, CloudFront, WAF | DNS and controlled application access |
| Traffic management | Application Load Balancer | Distribute application requests |
| Application | Amazon EKS | Run containerised application workloads |
| Container registry | Amazon ECR | Store container images |
| Database | Amazon RDS PostgreSQL | Persistent relational data |
| Messaging | SQS, SNS, EventBridge | Asynchronous communication |
| Security | IAM, KMS, Secrets Manager | Access control and data protection |
| Governance | Organizations, Control Tower | Account governance |
| CI/CD | Jenkins | Build, test and delivery automation |
| GitOps | Argo CD | Kubernetes desired-state reconciliation |
| Monitoring | CloudWatch and observability tools | Operational visibility |

## 5. Implementation Status

All components in this diagram represent the proposed architecture.

Their implementation and validation status will be updated as the project progresses.

