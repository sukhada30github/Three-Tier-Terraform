############################################
# General
############################################

variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-2"
}

variable "project_name" {
  description = "Project name used as a prefix for resource names (keep it short, ALB names max 32 chars)"
  type        = string
  default     = "three-tier"
}

variable "environment" {
  description = "Environment name (dev, test, prod)"
  type        = string
  default     = "dev"
}

############################################
# Networking
############################################

variable "vpc_cidr" {
  description = "CIDR block of the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "Public subnets (Web tier + ALB + NAT), one per AZ"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "app_subnet_cidrs" {
  description = "Private subnets for the App tier, one per AZ (same count as public subnets)"
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "db_subnet_cidrs" {
  description = "Private subnets for the DB tier, one per AZ (same count as public subnets)"
  type        = list(string)
  default     = ["10.0.21.0/24", "10.0.22.0/24"]
}

############################################
# Compute (Web + App tiers)
############################################

variable "instance_type" {
  description = "EC2 instance type for web and app tiers"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Existing EC2 key pair name (leave empty to launch without a key and use Session Manager)"
  type        = string
  default     = ""
}

variable "ssh_cidr" {
  description = "CIDR allowed to SSH into the web tier (use your own IP/32)"
  type        = string
  default     = "13.184.237.187/32"
}

variable "web_min_size" {
  type    = number
  default = 2
}

variable "web_max_size" {
  type    = number
  default = 4
}

variable "web_desired_capacity" {
  type    = number
  default = 2
}

variable "app_min_size" {
  type    = number
  default = 2
}

variable "app_max_size" {
  type    = number
  default = 4
}

variable "app_desired_capacity" {
  type    = number
  default = 2
}

variable "app_port" {
  description = "Port the app tier listens on"
  type        = number
  default     = 8080
}

############################################
# Database
############################################

variable "db_name" {
  type    = string
  default = "appdb"
}

variable "db_username" {
  description = "Master username (the password is generated and stored in AWS Secrets Manager)"
  type        = string
  default     = "admin"
}

variable "db_instance_class" {
  type    = string
  default = "db.t3.micro"
}

variable "db_allocated_storage" {
  description = "Storage in GiB"
  type        = number
  default     = 20
}

variable "db_engine_version" {
  description = "MySQL engine version"
  type        = string
  default     = "8.0"
}

variable "db_multi_az" {
  description = "Create a standby DB in another AZ (high availability)"
  type        = bool
  default     = true
}

variable "db_backup_retention" {
  description = "Days to keep automated backups (set 1 on free-tier accounts)"
  type        = number
  default     = 1
}
