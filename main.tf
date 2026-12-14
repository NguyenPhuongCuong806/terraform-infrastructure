provider "aws" {
  region = var.region
}

terraform {
  required_version = "~> 1.7.5" 

  backend "s3" {
    bucket         = "terraform-state-by-cuong"
    key            = "ecs/terraform.tfstate"
    region         = "ap-southeast-1"
    encrypt        = true
    dynamodb_table = "terraform-state"
  }
}

# resource "aws_key_pair" "cuong-123" {
#   key_name   = "cuong-123"
#   public_key = file("~/.ssh/id_ed25519.pub")
# }

# module "s3" {
#   source = "./modules/s3"
#   backend_bucket = var.backend_bucket
#   backend_key = var.backend_key
#   dynamodb_table = var.dynamodb_table
#   region = var.region
# }

module "security" {
  source = "./modules/security"
  vpc_id = module.network.vpc_id
  depends_on = [module.network]
}

module "network" {
  source = "./modules/network"
  vpc_cidr_block = var.vpc_cidr_block
  public_subnet_cidr_blocks = var.public_subnet_cidr_blocks
  private_subnet_cidr_blocks = var.private_subnet_cidr_blocks
  availability_zones = var.availability_zones
}

module "load_balancer" {
  source = "./modules/LB"
  security_group_ids = [module.security.cuong-123-public-sg]
  subnet_ids = module.network.public_subnet_ids
  vpc_id = module.network.vpc_id
  admin_domain_name = var.admin_domain_name
  domain_name = var.domain_name
}

module "ecs_cluster" {
  source = "./modules/ECS"
  mysql_database = var.mysql_database
  mysql_root_password = var.mysql_root_password
  image-mysql = var.image-mysql
  image-backend = var.image-backend
  cors_allowed_origins = var.cors_allowed_origins
  folder_upload_file = var.folder_upload_file
  job_pass_word_social = var.job_pass_word_social
  job_upload_file_base_uri = var.job_upload_file_base_uri
  job_datasource_url = var.job_datasource_url
  job_datasource_username = var.job_datasource_username
  spring_jpa_hibernate_ddl_auto = var.spring_jpa_hibernate_ddl_auto
  mysql_mail_password = var.mysql_mail_password
  mysql_mail_username = var.mysql_mail_username
  image-frontend-admin = var.image-frontend-admin
  backend_url = var.backend_url
  nextjs_url = var.nextjs_url
  image-frontend-jobland = var.image-frontend-jobland
  hostname = var.hostname
  next_public_fe_employee = var.next_public_fe_employee
  subnet_public_ids = module.network.public_subnet_ids
  subnet_private_ids = module.network.private_subnet_ids
  security_group_storage_ids = [module.security.storage-sg]
  security_group_backend_ids = [module.security.backend-sg]
  security_group_frontend_ids = [module.security.cuong-123-public-sg]
  target_group_arn_frontend = module.load_balancer.target_group_arn_frontend
  target_group_arn_frontend_admin = module.load_balancer.target_group_arn_frontend_admin
  task_role_arn = var.task_role_arn
  execution_role_arn = var.execution_role_arn
}