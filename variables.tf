variable "my_ip" {
  description = "Your public IP for SSH access"
  type        = string
  default     = "156.199.203.20/32"
}

variable "project" {
  description = "Project name"
  type        = string
  default     = "vois-laila"
}

variable "region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "eu-central-1"
}


variable "azs" {
  description = "Availability zones"
  type        = list(string)
  default     = ["eu-central-1a", "eu-central-1b", "eu-central-1c"]
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "EC2 key pair name"
  type        = string
  default     = "laila-key" # must match an existing key pair in AWS
}
