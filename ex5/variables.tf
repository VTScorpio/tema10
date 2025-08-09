variable "region" { default = "eu-central-1" }
variable "aws_endpoint" { default = "http://localhost:4566" }

variable "db_username" {
  description = "DB user"
  type        = string
  sensitive   = true
}

variable "db_password" {
  description = "DB password"
  type        = string
  sensitive   = true
}
