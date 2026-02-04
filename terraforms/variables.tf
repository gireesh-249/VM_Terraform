variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "instance_type" {
  type    = string
  default = "t3.small" # recommended for npm install in dev mode
}

variable "key_name" {
  type    = string
  default = ""
  description = "Optional: provide an existing key pair name. If empty, Terraform will generate one and save the private key locally."
}

variable "project_name" {
  type    = string
  default = "strapi-ec2"
}

variable "app_keys" { type = string, default = "" }
variable "api_token_salt" { type = string, default = "" }
variable "admin_jwt_secret" { type = string, default = "" }
variable "transfer_token_salt" { type = string, default = "" }
variable "jwt_secret" { type = string, default = "" }

variable "default_tags" {
  type = map(string)
  default = {}
}
