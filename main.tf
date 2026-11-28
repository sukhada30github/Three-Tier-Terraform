locals {
  name_prefix = "${var.project_name}-${var.environment}"
}

############################################
# Networking: VPC, IGW, subnets, NAT, routes
############################################
module "networking" {
  source = "./modules/networking"

  name_prefix         = local.name_prefix
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
  app_subnet_cidrs    = var.app_subnet_cidrs
  db_subnet_cidrs     = var.db_subnet_cidrs
}

############################################
# Tier 1 - Web (public ALB + Apache ASG)
############################################
module "web" {
  source = "./modules/web"

  name_prefix       = local.name_prefix
  vpc_id            = module.networking.vpc_id
  public_subnet_ids = module.networking.public_subnet_ids
  instance_type     = var.instance_type
  key_name          = var.key_name
  ssh_cidr          = var.ssh_cidr
  min_size          = var.web_min_size
  max_size          = var.web_max_size
  desired_capacity  = var.web_desired_capacity
  app_alb_dns_name  = module.app.alb_dns_name
}

############################################
# Tier 2 - App (internal ALB + private ASG)
############################################
module "app" {
  source = "./modules/app"

  name_prefix      = local.name_prefix
  vpc_id           = module.networking.vpc_id
  app_subnet_ids   = module.networking.app_subnet_ids
  web_sg_id        = module.web.web_sg_id
  instance_type    = var.instance_type
  app_port         = var.app_port
  min_size         = var.app_min_size
  max_size         = var.app_max_size
  desired_capacity = var.app_desired_capacity
  db_endpoint      = module.db.db_endpoint
}

############################################
# Tier 3 - Database (RDS MySQL Multi-AZ)
############################################
module "db" {
  source = "./modules/db"

  name_prefix          = local.name_prefix
  vpc_id               = module.networking.vpc_id
  db_subnet_ids        = module.networking.db_subnet_ids
  app_sg_id            = module.app.app_sg_id
  db_name              = var.db_name
  db_username          = var.db_username
  db_instance_class    = var.db_instance_class
  db_allocated_storage = var.db_allocated_storage
  db_engine_version    = var.db_engine_version
  db_multi_az          = var.db_multi_az
  db_backup_retention  = var.db_backup_retention
}
