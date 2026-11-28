output "website_url" {
  description = "Open this URL in your browser (public ALB)"
  value       = "http://${module.web.alb_dns_name}"
}

output "app_tier_url" {
  description = "App tier reached through the web tier"
  value       = "http://${module.web.alb_dns_name}/app/"
}

output "internal_app_alb_dns" {
  description = "Internal ALB of the app tier (only reachable inside the VPC)"
  value       = module.app.alb_dns_name
}

output "rds_endpoint" {
  description = "RDS MySQL endpoint"
  value       = module.db.db_endpoint
}

output "rds_secret_arn" {
  description = "Secrets Manager secret holding the DB master password"
  value       = module.db.master_user_secret_arn
}

output "vpc_id" {
  value = module.networking.vpc_id
}

output "nat_gateway_public_ips" {
  value = module.networking.nat_gateway_public_ips
}
