# modules/ec2-instance/variables.tf

variable "project_name" {
  description = "The name of the project for tagging."
  type        = string
}

variable "environment" {
  description = "The environment name (e.g., dev, prod) for tagging."
  type        = string
}

variable "ami_id" {
  description = "The AMI ID for the EC2 instance."
  type        = string
}

variable "instance_type" {
  description = "The type of the EC2 instance."
  type        = string
}

variable "subnet_id" {
  description = "The ID of the subnet to launch the instance in."
  type        = string
}

variable "vpc_id" {
  description = "The ID of the VPC where the security group will be created."
  type        = string
}