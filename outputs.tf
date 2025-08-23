output "vpc_id" {
  value = module.vpc.vpc_id
}
output "alb_dns_name" {
  value = module.alb.dns_name
}

output "asg_name" {
  value = module.asg.asg_name
}

output "rds_endpoint"   { value = module.rds.db_endpoint }
output "db_secret_name" { value = module.rds.db_secret_name }
