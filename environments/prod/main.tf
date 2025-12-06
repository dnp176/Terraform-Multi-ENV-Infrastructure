# environments/dev/main.tf

# Configure the AWS Provider
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Call the reusable VPC module
module "vpc" {
  # Path to the module folder
  source = "../../modules/vpc"

  # Pass variables from terraform.tfvars to the module
  project_name         = var.project_name
  environment          = var.environment
  vpc_cidr_block       = var.vpc_cidr_block
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones   = var.availability_zones
}

# Call the reusable EC2 instance module for prod
module "ec2_prod_instance" {
  source = "../../modules/ec2-instance"

  project_name  = var.project_name
  environment   = var.environment
  ami_id        = var.ec2_ami_id
  instance_type = var.ec2_instance_type
  vpc_id        = module.vpc.vpc_id

  # Use the first public subnet created by the vpc module
  # The `[0]` selects the first element from the list of public subnet IDs.
  subnet_id = module.vpc.public_subnet_ids[0]
}

# Example of how to use the module's output
output "prod_vpc_id" {
  description = "The ID of the VPC created for the prod environment."
  value       = module.vpc.vpc_id
}

output "prod_public_subnets" {
  description = "Public subnet IDs for the prod environment."
  value       = module.vpc.public_subnet_ids
}

output "prod_private_subnets" {
  description = "Private subnet IDs for the prod environment."
  value       = module.vpc.private_subnet_ids
}

output "prod_ec2_instance_id" {
  description = "The ID of the EC2 instance in the prod environment."
  value       = module.ec2_prod_instance.instance_id
}

output "prod_ec2_public_ip" {
  description = "The public IP of the EC2 instance in the prod environment."
  value       = module.ec2_prod_instance.public_ip
}
