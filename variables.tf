variable "region" {
  description = "AWS region"
  type        = string
  default     = "eu-central-1"
}

variable "project" {
  description = "Project name prefix"
  type        = string
  default     = "ha-webapp-laila-nabil"
}

//added area zones -laila
variable "azs" {
  default = ["eu-central-1a", "eu-central-1b"]
}
