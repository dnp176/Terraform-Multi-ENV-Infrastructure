# modules/ec2-instance/main.tf

locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# 1. Create a Security Group for the EC2 instance
# This allows SSH access. For production, you should restrict the source IP.
resource "aws_security_group" "instance_sg" {
  name        = "${var.project_name}-instance-sg-${var.environment}"
  description = "Allow SSH inbound traffic"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # WARNING: For production, restrict this to your IP.
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-instance-sg-${var.environment}"
  })
}

# 2. Create the EC2 Instance
resource "aws_instance" "main" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.instance_sg.id]
  associate_public_ip_address = true # Required to get a public IP in a public subnet

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project_name}-instance-${var.environment}"
    }
  )
}