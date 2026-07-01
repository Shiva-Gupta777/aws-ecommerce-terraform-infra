# AWS E-Commerce Infrastructure — Terraform

Production-grade AWS infrastructure built with Terraform.

## Architecture
- VPC with public and private subnets across 2 AZs
- Application Load Balancer
- EC2 application servers in private subnets
- RDS MySQL database
- NAT Gateway
- Remote state with S3 and DynamoDB locking

## Tech Stack
- Terraform
- AWS (VPC, EC2, ALB, RDS, S3, DynamoDB)
- Amazon Linux 2

## How to Deploy
terraform init
terraform plan
terraform apply
