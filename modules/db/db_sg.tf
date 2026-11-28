# Security group for the database: MySQL only from the app tier
resource "aws_security_group" "db" {
  name        = "${var.name_prefix}-db-sg"
  description = "DB tier - MySQL only from the app tier"
  vpc_id      = var.vpc_id

  ingress {
    description     = "MySQL from app tier"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [var.app_sg_id]
  }

  tags = {
    Name = "${var.name_prefix}-db-sg"
  }
}
