variable "project" { type = string }
variable "subnet_ids" { type = list(string) }
variable "launch_template_id" { type = string }
variable "lt_version" { type = string }
variable "target_group_arn" { type = string }
