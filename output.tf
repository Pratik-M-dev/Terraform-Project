# Define Output Values
# Attribute Reference: EC2 Instance Public IP
output "ec2_instance_publicip" {
  description = "EC2 Instance Public IP"
  value       = aws_instance.my_ec2_vm[*].public_ip
}

# Argument Reference: VPC ID
output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}
