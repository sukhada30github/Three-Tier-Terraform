# Security group for the web tier instances
resource "aws_security_group" "web" {
  name        = "${var.name_prefix}-web-sg"
  description = "Web tier - HTTP only from the ALB, SSH from admin IP"
  vpc_id      = var.vpc_id

  ingress {
    description     = "HTTP from the public ALB"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  ingress {
    description = "SSH from admin IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_cidr]
  }

  egress {
    description = "All outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.name_prefix}-web-sg"
  }
}
