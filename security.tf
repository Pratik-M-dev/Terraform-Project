#create security group
resource "aws_security_group" "deny_all_sg" {
  name        = "my-sg"
  description = "Security Group that blocks all inbound and outbound traffic"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "my-sg"
  }
}