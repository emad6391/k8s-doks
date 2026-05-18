locals {
  name = "${var.cluster_name}-${var.environment}"
}

module "vpc" {
  source = "../../../modules/vpc"

  name   = local.name
  region = var.region
}

module "doks" {
  source = "../../../modules/doks"

  name   = local.name
  region = var.region

  vpc_id = module.vpc.vpc_id

  min_nodes = var.min_nodes
  max_nodes = var.max_nodes
}

module "mongodb" {
  source = "../../../modules/mongodb"

  name   = local.name
  region = var.region

  vpc_id = module.vpc.vpc_id
}