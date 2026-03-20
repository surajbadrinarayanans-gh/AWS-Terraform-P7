variable "key_name" {
  description = "EC2 Key Pair Name"
  type        = string
}

variable "my_ip" {
  description = "Your IP for SSH"
  type        = string
}

variable "azs" {
  description = "Availability Zones"
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
}