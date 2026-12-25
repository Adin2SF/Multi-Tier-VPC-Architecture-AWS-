# Architecture notes

## Network tiers
- **Public tier:** two public subnets in separate AZs host the internet-facing ALB. The public route table sends internet traffic to the Internet Gateway.
- **Private tier:** two private subnets host the application Auto Scaling Group. Instances have no public IPs. A NAT Gateway provides outbound access for package installation.
- **Security boundary:** ALB security group permits inbound TCP/80. App security group permits TCP/8080 only from the ALB security group.

## Request path
Client → ALB listener (HTTP/80) → target group (HTTP/8080) → Java service on a private EC2 instance.

`/health` is the target group's health-check endpoint. The root endpoint returns the instance hostname and timestamp.

## Availability trade-off
The ALB spans two AZs and the Auto Scaling Group places instances in both private subnets. This cost-conscious example uses one NAT Gateway, which creates a single-AZ egress dependency. A production design needing AZ-independent egress would generally use one NAT Gateway per AZ or an approved alternative.
