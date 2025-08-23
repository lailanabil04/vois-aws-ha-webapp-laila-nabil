# -------------------------------
# VPC
# -------------------------------
module "vpc" {
  source  = "./modules/vpc"
  project = var.project
  azs     = var.azs
}

# -------------------------------
# Security Groups
# -------------------------------
module "security_groups" {
  source  = "./modules/security-groups"
  project = var.project
  vpc_id  = module.vpc.vpc_id
  my_ip   = var.my_ip
}

# -------------------------------
# IAM
# -------------------------------
data "aws_caller_identity" "current" {}

module "iam" {
  source                  = "./modules/iam"
  project                 = var.project
  secretsmanager_read_arns = ["arn:aws:secretsmanager:${var.region}:${data.aws_caller_identity.current.account_id}:secret:${module.rds.db_secret_name}*"]
  s3_bucket_arn           = module.s3.bucket_arn
}

# -------------------------------
# S3
# -------------------------------

module "s3" {
  source      = "./modules/s3"
  bucket_name = "vois-laila-uploads-bucket"
  ec2_role_arn = module.iam.ec2_role_arn
}

# -------------------------------
# RDS
# -------------------------------
module "rds" {
  source      = "./modules/rds"
  project     = var.project
  subnet_ids  = module.vpc.private_subnet_ids
  db_sg_id    = module.security_groups.db_sg_id
  db_name     = "appdb"
  db_username = "appuser"
}

# -------------------------------
# EC2
# -------------------------------
module "ec2" {
  source = "./modules/ec2"
}

# -------------------------------
# Launch Template
# -------------------------------
module "launch_template" {
  source                = "./modules/launch-template"
  project               = var.project
  instance_type         = var.instance_type
  key_name              = var.key_name
  security_group_id     = module.security_groups.ec2_sg_id
  instance_profile_name = module.iam.instance_profile_name
  region                = var.region
  db_secret_name        = module.rds.db_secret_name
}

# -------------------------------
# Application Load Balancer
# -------------------------------
module "alb" {
  source            = "./modules/alb"
  project           = var.project
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  security_group_id = module.security_groups.alb_sg_id
}

# -------------------------------
# Auto Scaling Group
# -------------------------------
module "asg" {
  source             = "./modules/asg"
  project            = var.project
  subnet_ids         = module.vpc.public_subnet_ids 
  launch_template_id = module.launch_template.id
  lt_version         = module.launch_template.latest_version
  target_group_arn   = module.alb.target_group_arn
}