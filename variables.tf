variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}
variable "project_name" {
  description = "Short unique resource name"
  type        = string
  default     = "multi-tier-java-demo"
}
variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}
variable "instance_type" {
  description = "Illustrative instance type; validate against measured workload"
  type        = string
  default     = "t3.micro"
}
variable "ami_id" {
  description = "Optional Amazon Linux 2023 x86_64 AMI override"
  type        = string
  default     = ""
}
variable "app_port" {
  type    = number
  default = 8080
}
variable "tags" {
  type = map(string)
  default = {
    Environment = "demo"
    ManagedBy   = "Terraform"
  }
}
