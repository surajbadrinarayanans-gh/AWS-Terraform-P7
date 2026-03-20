variable "vpc_id" {}
variable "private_subnet_ids" {
  type = list(string)
}

variable "target_group_arn" {}

variable "project_name" {
  default = "3tier"
}

variable "alb_sg_id" {}

variable "bastion_sg_id" {}