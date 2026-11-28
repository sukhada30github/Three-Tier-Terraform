variable "name_prefix" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "app_subnet_ids" {
  type = list(string)
}

variable "web_sg_id" {
  description = "Security group of the web tier (allowed to call the internal ALB)"
  type        = string
}

variable "instance_type" {
  type = string
}

variable "app_port" {
  type = number
}

variable "min_size" {
  type = number
}

variable "max_size" {
  type = number
}

variable "desired_capacity" {
  type = number
}

variable "db_endpoint" {
  description = "RDS endpoint shown on the app page (no credentials)"
  type        = string
}
