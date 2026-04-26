variable "aws_region" { default = "ap-south-1" }
variable "project" { default = "quickwave" }
variable "domain_name" { default = "quickwave.example.com" }
variable "db_password" { type = string sensitive = true }
