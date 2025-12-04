# Security Group
resource "aws_security_group" "sg" {
  name = "${var.project_name}-sg"
  description = "Allow SSH, HTTP, HTTPS"
  vpc_id = aws_vpc.main.id

  dynamic "ingress" {
    for_each = [22, 80, 443]
    content {
      from_port = ingress.value
      to_port  = ingress.value
      protocol = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  }

  egress {
    from_port = 0
    to_port  = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
