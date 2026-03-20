module "vpc" {
  source = "./modules/vpc"

  azs = var.azs
}

module "bastion" {
  source = "./modules/bastion"

  vpc_id           = module.vpc.vpc_id
  public_subnet_id = module.vpc.public_subnet_ids[0]

  key_name = var.key_name
  my_ip    = var.my_ip
}

module "alb" {
  source = "./modules/alb"

  vpc_id             = module.vpc.vpc_id
  public_subnet_ids  = module.vpc.public_subnet_ids
}

module "app_tier" {
  source = "./modules/app-tier"

  vpc_id             = module.vpc.vpc_id
  private_subnet_ids = module.vpc.private_subnet_ids

  target_group_arn = module.alb.target_group_arn
  alb_sg_id        = module.alb.alb_sg_id
  bastion_sg_id    = module.bastion.bastion_sg_id
}