terraform {
  backend "s3" {
    bucket         = "suraj-3tier-tf-state"
    key            = "3tier/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "suraj-terraform-locks"
    encrypt        = true
  }
}