aws_region   = "us-east-2"
project_name = "three-tier"
environment  = "dev"

# Your public IP for SSH to the web tier
ssh_cidr = "13.184.237.187/32"

# Leave empty to connect with Session Manager / EC2 Instance Connect (no key pair)
key_name = ""

# Set to false to save cost while learning (removes the standby DB)
db_multi_az = true
