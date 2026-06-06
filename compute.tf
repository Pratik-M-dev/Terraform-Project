# Terraform Settings Block
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Provider Block
provider "aws" {
  profile = "default" # AWS Credentials Profile configured on your local desktop terminal  $HOME/.aws/credentials
  region  = var.aws_region
}

# Resource Block

# Create EC2 Instance
resource "aws_instance" "my_ec2_vm" {
  ami                    = var.ec2_ami_id
  instance_type          = var.ec2_instance_type
  count                  = var.ec2_instance_count
  user_data              = <<-EOF
    #!/bin/bash
    sudo yum update -y
    amazon-linux-extras install nginx1 -y
    systemctl start nginx
    systemctl enable nginx
    EOF
  subnet_id              = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.deny_all_sg.id]
  tags = {
    "Name" = "my_ec2_vm"
  }
}