# environments/dev/variables.tf

variable "aws_region" {
  description = "The AWS region to deploy the resources in."
  type        = string
  default     = "ap-south-1" # Example: Mumbai region
}

variable "project_name" {
  description = "The name of the project."
  type        = string
}

variable "environment" {
  description = "The environment name (e.g., dev, prod)."
  type        = string
}

variable "vpc_cidr_block" {
  description = "The CIDR block for the VPC."
  type        = string
}

variable "public_subnet_cidrs" {
  description = "A list of CIDR blocks for the public subnets."
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "A list of CIDR blocks for the private subnets."
  type        = list(string)
}

variable "availability_zones" {
  description = "A list of Availability Zones to deploy the subnets into."
  type        = list(string)
}

variable "ec2_ami_id" {
  description = "AMI ID for the EC2 instance."
  type        = string
}

variable "ec2_instance_type" {
  description = "Instance type for the EC2 instance."
  type        = string
}
