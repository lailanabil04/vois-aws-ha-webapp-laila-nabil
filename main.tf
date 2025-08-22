//updated module vpc -laila
module "vpc" {
  source = "./modules/vpc"
  project = var.project
  azs     = var.azs
}


module "iam" {
  source = "./modules/iam"
}

module "s3" {
  source = "./modules/s3"
}

module "rds" {
  source = "./modules/rds"
}

module "ec2" {
  source = "./modules/ec2"
}
