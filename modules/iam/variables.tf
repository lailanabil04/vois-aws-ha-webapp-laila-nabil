variable "project" {
  type = string
}

variable "secretsmanager_read_arns" {
  type    = list(string)
  default = []
}

variable "s3_bucket_arn" {
  description = "ARN of the S3 bucket"
  type        = string
}