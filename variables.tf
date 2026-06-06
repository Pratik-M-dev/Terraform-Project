# Input Variables
variable "aws_region" {
  description = "Region in which AWS resources to be created"
  type        = string
  default     = "us-east-1"
}
# VPC Variable
variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "192.168.0.0/22" # 
}

variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
  default     = "My-VPC-1"
}

variable "public_subnet_cidr" {
  description = "CIDR block for Public Subnet"
  type        = string # to store several CIDR blocks and create multiple subnets dynamically.
  default     = "192.168.2.0/23"
}


variable "ec2_ami_id" {
  description = "AMI ID"
  type        = string
  default     = "ami-00e801948462f718a" # Amazon2 Linux AMI ID
}

variable "ec2_instance_count" {
  description = "EC2 Instance Count"
  type        = number
  default     = 1
}

variable "ec2_instance_type" {
  description = "EC2 Instance Type"
  type        = string
  default     = "t2.micro"

}
