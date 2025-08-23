variable "project"           { type = string }
variable "subnet_ids"        { type = list(string) }     
variable "db_sg_id"          { type = string }           
variable "db_name" {
  type    = string
  default = "appdb"
}

variable "db_username" {
  type    = string
  default = "appuser"
}

