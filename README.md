# Multi-Tier AWS VPC Deployment with Application Load Balancer

**Stack:** AWS VPC, public/private subnets, EC2, ALB, Java, Terraform

## Project overview
This repository is a reproducible Infrastructure-as-Code example:
- Internet-facing Application Load Balancer (ALB) across two public subnets/AZs.
- Java application instances in private subnets across two AZs.
- Security groups allow application traffic only from the ALB.
- Terraform provisions networking, load balancing and EC2 Auto Scaling.
- The Java service returns its hostname so ALB target distribution can be observed.

> **Status and honesty:** This is a generated project scaffold. It does not prove a historical deployment or a successful AWS run. Only describe it as deployed/tested after you execute it and capture genuine evidence.

## Architecture

```mermaid
flowchart TB
  U[Internet user] --> ALB[Public ALB :80]
  subgraph VPC[AWS VPC]
    subgraph AZ1[Availability Zone A]
      P1[Public subnet A]
      Q1[Private subnet A]
      E1[Java EC2 A]
      Q1 --> E1
    end
    subgraph AZ2[Availability Zone B]
      P2[Public subnet B]
      Q2[Private subnet B]
      E2[Java EC2 B]
      Q2 --> E2
    end
    ALB --- P1
    ALB --- P2
    ALB --> E1
    ALB --> E2
    NAT[Single NAT Gateway - demo cost trade-off]
    Q1 --> NAT
    Q2 --> NAT
  end
  IGW[Internet Gateway] --- ALB
  NAT --- IGW
```

## Repository structure

```text
.
├── app/src/main/java/com/example/HealthServer.java
├── scripts/test-alb.sh
├── terraform/
│   ├── versions.tf
│   ├── variables.tf
│   ├── main.tf
│   ├── outputs.tf
│   └── terraform.tfvars.example
├── docs/
│   ├── architecture.md
│   └── cost-and-sizing.md
└── .gitignore
```

## Prerequisites
- AWS account and permissions for VPC, EC2, ALB, Auto Scaling, IAM-related operations and networking.
- AWS CLI credentials configured.
- Terraform 1.5+.
- Shell, Linux/macOS or Git Bash.

**Cost warning:** ALB, NAT Gateway, EC2, EBS, public IPv4 and data transfer can incur charges. One NAT Gateway is used to reduce demo cost but creates a single-AZ egress dependency. Review current regional pricing, set a budget alert and destroy resources immediately after testing.

## Deploy

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
# Set a unique project_name if needed.
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

Terraform outputs `alb_dns_name`. Test:

```bash
curl http://$(terraform output -raw alb_dns_name)/
```

The response includes the instance hostname. Repeated requests can show which target answered.

Check **EC2 → Target Groups → Targets** and wait until both targets are healthy.

## Clean up

```bash
terraform destroy
```

Verify the ALB, NAT Gateway, EC2 instances, Elastic IP and VPC resources are removed. Check the Billing console for remaining resources.

## Security design
- ALB security group permits inbound HTTP/80 for this demo.
- Application security group permits TCP/8080 only from the ALB security group.
- EC2 instances are in private subnets and have no public IP.
- HTTP is used for simplicity. Production should use HTTPS/ACM, DNS, access logs, monitoring, patching, secrets management and least-privilege IAM.
- Never commit credentials, private keys, Terraform state or `terraform.tfvars`.

## Cost and sizing
The default `t3.micro` is an illustrative starting point, not a universal sizing recommendation. Evaluate CPU, memory, network throughput, latency and error rate under representative load. See [docs/cost-and-sizing.md](docs/cost-and-sizing.md).

## Evidence checklist
After a real deployment, add your own screenshots:
- VPC with two public and two private subnets.
- ALB details and Availability Zones.
- Target group showing two healthy targets.
- Terminal/browser response from the ALB.
- CloudWatch metrics used for sizing observations.

Do not fabricate screenshots or utilization/savings figures.
