output "alb_dns_name" {
  value = aws_lb.app.dns_name
}

output "app_sg_id" {
  value = aws_security_group.app.id
}

output "internal_alb_sg_id" {
  value = aws_security_group.internal_alb.id
}

output "asg_name" {
  value = aws_autoscaling_group.app.name
}
