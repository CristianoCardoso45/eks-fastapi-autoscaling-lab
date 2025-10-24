
terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }

  # Backend remoto no S3 para armazenar o estado
  backend "s3" {
    bucket         = "eks-fastapi-autoscaling-lab"
    key            = "eks-lab/terraform.tfstate"
    region         = "us-east-2"
    encrypt        = true
  }
}

provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source = "../../modules/vpc"

  vpc_cidr            = var.vpc_cidr
  public_subnet_count = var.public_subnet_count
}

module "eks" {
  source = "../../modules/eks"
  vpc_id          = module.vpc.vpc_id
  subnets         = module.vpc.public_subnets
  cluster_name    = var.cluster_name
  node_group_name = var.node_group_name
  instance_type    = var.instance_type
  desired_capacity = var.desired_capacity
  min_capacity     = var.min_capacity
  max_capacity     = var.max_capacity
}

module "ecr" {
  source = "../../modules/ecr"
  ecr_repository_name = var.ecr_repository_name
}
