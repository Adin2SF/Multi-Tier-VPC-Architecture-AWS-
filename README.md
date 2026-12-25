# Multi-Tier AWS VPC Deployment with Application Load Balancer

**Technology Stack:** AWS VPC, EC2, Application Load Balancer, Auto Scaling, Public & Private Subnets, Java, Terraform

## Project Overview

## Architecture Diagram

![Multi-Tier AWS VPC Architecture](architecture.png)

Designed a multi-tier AWS network architecture using Amazon VPC, with public and private subnets distributed across two Availability Zones. Hosted Java application instances in private subnets and configured an internet-facing Application Load Balancer (ALB) to distribute incoming traffic across multiple instances.

Infrastructure provisioning and configuration are managed using Terraform, following Infrastructure as Code (IaC) principles.

## Architecture

```mermaid
flowchart TB
    U[Internet Users] --> ALB[Application Load Balancer]

    subgraph VPC[AWS Virtual Private Cloud]
        subgraph AZ1[Availability Zone 1]
            P1[Public Subnet]
            S1[Private Subnet]
            EC1[EC2 Instance - Java App]
            S1 --> EC1
        end

        subgraph AZ2[Availability Zone 2]
            P2[Public Subnet]
            S2[Private Subnet]
            EC2[EC2 Instance - Java App]
            S2 --> EC2
        end

        ALB --> EC1
        ALB --> EC2
        NAT[NAT Gateway]
        S1 --> NAT
        S2 --> NAT
    end

    IGW[Internet Gateway] --> ALB
    NAT --> IGW
```

## Key Components

- **Amazon VPC:** Created an isolated virtual network with a defined CIDR block.
- **Public and Private Subnets:** Segregated internet-facing resources from application infrastructure across two Availability Zones.
- **Internet Gateway:** Enabled internet connectivity for resources in public subnets.
- **NAT Gateway:** Provided outbound internet access to instances in private subnets.
- **Application Load Balancer:** Distributed incoming HTTP requests across multiple EC2 application instances.
- **EC2 Instances:** Hosted the Java application within private subnets.
- **Auto Scaling Group:** Maintained the desired number of application instances across Availability Zones.
- **Security Groups:** Restricted application traffic to requests originating from the ALB.
- **Terraform:** Automated AWS infrastructure provisioning and configuration.

## Technical Implementation

1. Designed a multi-tier VPC architecture with public and private subnet segregation.
2. Configured networking components, including Internet Gateway, NAT Gateway and route tables.
3. Configured an internet-facing Application Load Balancer with a target group and HTTP listener.
4. Deployed Java application instances in private subnets using an EC2 Launch Template and Auto Scaling Group.
5. Implemented security group rules to allow application traffic only through the ALB.
6. Configured health checks to monitor application instance availability.
7. Used Terraform to define and provision the infrastructure through configuration files.

## Monitoring and Cost Considerations

- Application availability can be monitored through ALB target health checks.
- EC2 resource utilization and performance can be evaluated using Amazon CloudWatch metrics.
- Instance sizing can be assessed based on CPU utilization, memory requirements and application workload.
- NAT Gateway placement and EC2 instance sizing are important considerations for infrastructure cost optimization.

## Repository Structure

```text
Multi-Tier-VPC-Architecture-AWS/
│
├── .gitignore
├── HealthServer.java
├── README.md
├── architecture.md
├── cost-and-sizing.md
├── main.tf
├── outputs.tf
├── terraform.tfvars.example
├── test-alb.sh
├── variables.tf
└── versions.tf
```

## File Description

| File | Description |
|---|---|
| `HealthServer.java` | Java application server |
| `main.tf` | Main AWS infrastructure resources |
| `variables.tf` | Terraform input variables |
| `outputs.tf` | Terraform output values |
| `versions.tf` | Terraform and provider version requirements |
| `terraform.tfvars.example` | Example Terraform variable values |
| `architecture.md` | Detailed architecture documentation |
| `cost-and-sizing.md` | Infrastructure cost and instance sizing considerations |
| `test-alb.sh` | Shell script for testing ALB responses |
| `.gitignore` | Excludes unnecessary and sensitive files |

## Key Learning Outcomes

- AWS networking and multi-tier architecture design.
- Application Load Balancer configuration and traffic distribution.
- EC2 Auto Scaling and private subnet deployment.
- AWS security groups and network traffic control.
- Infrastructure provisioning using Terraform.
- Cloud infrastructure monitoring and cost considerations.


