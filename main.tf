# Fetch the latest Amazon Linux 2 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.19.0"

  name = "${var.environment}-vpc"
  cidr = "10.0.0.0/16"

  azs             = ["${var.region}a", "${var.region}b", "${var.region}c"]
  private_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
  public_subnets  = ["10.0.101.0/24"]

  enable_dns_hostnames = true
}

module "app_infra" {
  source = "./modules/app_infra"

  environment         = var.environment
  bucket_name         = "${var.environment}-${var.app_name}-assets"
  dynamodb_table_name = "${var.environment}-${var.app_name}-table"
  ami_id              = data.aws_ami.amazon_linux.id
  subnet_id           = module.vpc.private_subnets[0]
}
