# Welcome to my Task 2 AWS+ Terraform :) 
# Highly Available Web App on AWS with Terraform

This repo contains the Terraform code I used to set up a scalable, highly available web app on AWS. I aimed for modularity, and reusability in the design.

## Architecture
- VPC with 2 public and 2 private subnets spread across different Availability Zones.
- Application Load Balancer (ALB) set up in the public subnets to handle traffic.
- Auto Scaling Group (ASG) with a Launch Template to run Nginx instances across 2 AZs.
- RDS MySQL database running in the private subnets, with credentials stored in AWS Secrets Manager.
- S3 bucket for uploading files, set up with versioning and encryption.
- IAM roles and policies to keep access limited to what’s needed for EC2, S3, and Secrets Manager.


## Prerequisites
- AWS CLI set up with your credentials and region (like eu-central-1).
- Terraform installed (I used version 1.5.0 or newer).
- An SSH key pair uploaded to AWS (use var.key_name in variables.tf).

## Deployment Instructions
1. Clone this repo to your machine:
git clone https://github.com/lailanabil04/vois-aws-ha-webapp-laila-nabil.git
cd vois-aws-ha-webapp-laila-nabil

2. Get Terraform ready:
terraform init

3. Check that everything looks good:
terraform validate

4. See what will be created:
terraform plan -out=plan.tfplan

5. Build it all:
terraform apply plan.tfplan
text- Type ‘yes’ when it asks to confirm.

## Destruction Instructions
1. Tear it all down when you’re done to avoid extra costs:
terraform destroy
text- Type ‘yes’ when it asks to confirm.