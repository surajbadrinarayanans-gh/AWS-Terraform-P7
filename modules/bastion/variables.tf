variable "vpc_id" {}

variable "public_subnet_id" {}

variable "key_name" {
  description = "SSH key pair name"
}

variable "my_ip" {
  description = "Your IP for SSH access"
}

variable "project_name" {
  default = "3tier"
}