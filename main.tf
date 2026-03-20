module "network_primary" {
  source = "./modules/network"

  providers = {
    aws = aws
  }

  name             = "${var.project_name}-${local.workspace_name}-primary-sg"
  vpc_id           = var.vpc_id
  allowed_ssh_cidr = var.allowed_ssh_cidr
  ingress_ports    = [22, 80]
  tags             = local.common_tags
}

module "network_secondary" {
  source = "./modules/network"

  providers = {
    aws = aws.secondary
  }

  name             = "${var.project_name}-${local.workspace_name}-secondary-sg"
  vpc_id           = var.vpc_id
  allowed_ssh_cidr = var.allowed_ssh_cidr
  ingress_ports    = [22]
  tags             = merge(local.common_tags, { RegionRole = "secondary" })
}

module "compute" {
  source = "./modules/compute"

  providers = {
    aws = aws
  }

  name               = "${var.project_name}-${local.workspace_name}-ec2"
  ami_id             = var.ami_id
  instance_type      = local.instance_type
  subnet_id          = var.subnet_id
  security_group_ids = [module.network_primary.security_group_id]
  key_name           = var.key_name
  tags               = local.common_tags
}

resource "aws_eip" "this" {
  domain   = "vpc"
  instance = module.compute.instance_id

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-${local.workspace_name}-eip"
  })
}

