variable "vpc_id" {}
variable "public_subnet_ids" {
  type = list(string)
}

variable "project_name" {
  default = "3tier"
}