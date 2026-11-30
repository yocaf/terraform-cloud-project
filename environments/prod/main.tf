terraform {
  required_version = ">= 1.11.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Le nom du bucket est fourni avec -backend-config
  backend "s3" {
    key          = "prod/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = local.common_tags
  }
}

locals {
  name_prefix = "${var.project_name}-${var.environment}"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
  }
}

module "network" {
  source              = "../../modules/network"
  name_prefix         = local.name_prefix
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = [for n in [1, 2] : cidrsubnet(var.vpc_cidr, 8, n)]
  app_subnet_cidrs    = [for n in [11, 12] : cidrsubnet(var.vpc_cidr, 8, n)]
  db_subnet_cidrs     = [for n in [21, 22] : cidrsubnet(var.vpc_cidr, 8, n)]
}

module "security" {
  source      = "../../modules/security"
  name_prefix = local.name_prefix
  vpc_id      = module.network.vpc_id
}

module "load_balancer" {
  source            = "../../modules/load-balancer"
  name_prefix       = local.name_prefix
  vpc_id            = module.network.vpc_id
  subnet_ids        = module.network.public_subnet_ids
  security_group_id = module.security.alb_sg_id
}

module "compute" {
  source                = "../../modules/compute"
  name_prefix           = local.name_prefix
  subnet_ids            = module.network.app_subnet_ids
  security_group_id     = module.security.app_sg_id
  instance_profile_name = module.security.instance_profile_name
  target_group_arn      = module.load_balancer.target_group_arn
  instance_type         = var.instance_type
  min_size              = var.min_size
  max_size              = var.max_size
  tags                  = local.common_tags

  # Les instances ont besoin de la sortie Internet pour installer nginx
  depends_on = [module.network, module.security]
}

module "database" {
  source            = "../../modules/database"
  name_prefix       = local.name_prefix
  subnet_ids        = module.network.db_subnet_ids
  security_group_id = module.security.db_sg_id
  instance_class    = var.db_instance_class
  multi_az          = var.db_multi_az
}

module "storage" {
  source      = "../../modules/storage"
  name_prefix = local.name_prefix
}
