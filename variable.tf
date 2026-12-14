variable "region" {
  type = string
  description = "The AWS region to create resources in."
  default = "ap-southeast-1"
}

variable "instance_type" {
  description = "The type of instance to create."
  default     = "t3.medium"
}

variable "image_id" {
  type        = map(string)
  description = "The ID of the AMI to use for the instance."
  default = {
    "ap-southeast-1" : "ami-0cefdb30905dbeb73"
    "ap-northeast-1" : "ami-0dfa284c9d7b2adad"
  }
}

variable "vpc_cidr_block" {
  type = string
  description = "The CIDR block for the VPC."
}

variable "public_subnet_cidr_blocks" {
  type = list(string)
  description = "The CIDR blocks for the public subnets."
}

variable "private_subnet_cidr_blocks" {
  type = list(string)
  description = "The CIDR blocks for the private subnets."
}

variable "availability_zones" {
  type = list(string)
  description = "A list of availability zones in which to create subnets."
}

variable "backend_desired_capacity" {
  type        = number
  description = "The desired capacity of the backend autoscaling group."
  default     = 2
}

variable "backend_max_size" {
  type        = number
  description = "The maximum size of the backend autoscaling group."
  default     = 3
}

variable "backend_min_size" {
  type        = number
  description = "The minimum size of the backend autoscaling group."
  default     = 1
}

variable "frontend_desired_capacity" {
  type        = number
  description = "The desired capacity of the frontend autoscaling group."
  default     = 2
}

variable "frontend_max_size" {
  type        = number
  description = "The maximum size of the frontend autoscaling group."
  default     = 3
}

variable "frontend_min_size" {
  type        = number
  description = "The minimum size of the frontend autoscaling group."
  default     = 1
}

variable "admin_domain_name" {
  type        = string
  description = "The admin domain name for the load balancer."
  default     = "admin.phuongcuong.click"
}

variable "domain_name" {
  type        = string
  description = "The domain name for the load balancer."
  default     = "phuongcuong.click"
}

variable "mysql_database" {
  type        = string
  description = "The name of the MySQL database."
  default     = "be-jobland"
}

variable "mysql_username" {
  type        = string
  description = "The username for the MySQL database."
  default     = "root"
}

variable "mysql_root_password" {
  type        = string
  description = "The root password for the MySQL database."
  default     = "123456"
}

variable "image-mysql" {
  type        = string
  description = "Image for the Mysql."
  default     = "183004895411.dkr.ecr.ap-southeast-1.amazonaws.com/ecs-job-land:mysql-9.7"
}

variable "image-backend" {
  type        = string
  description = "Image for the Backend."
  default     = "183004895411.dkr.ecr.ap-southeast-1.amazonaws.com/ecs-job-land:be-3011"
}

variable "cors_allowed_origins" {
  type        = string
  description = "The allowed origins for CORS."
  default     = "http://frontend-admin-service,http://frontend-jobland-service:3000,http://admin.phuongcuong.click,http://phuongcuong.click"
}

variable "folder_upload_file" {
  type        = string
  description = "The folder for uploading files."
  default     = "/upload/"
}

variable "job_pass_word_social" {
  type        = string
  description = "The password for social jobs."
  default     = "12345678"
}

variable "job_upload_file_base_uri" {
  type        = string
  description = "The base URI for uploading files."
  default     = "file:///upload/"
}

variable "job_datasource_url" {
  type        = string
  description = "The datasource URL for the job."
  default     = "jdbc:mysql://storage-mysql-service:3306/be-jobland"
}

variable "job_datasource_username" {
  type        = string
  description = "The datasource username for the job."
  default     = "root"
}

variable "spring_jpa_hibernate_ddl_auto" {
  type        = string
  description = "The Hibernate DDL auto configuration for Spring JPA."
  default     = "update"
}

variable "mysql_mail_password" {
  type        = string
  description = "The password for the MySQL mail user."
  default     = "sjlpnusvzhjfmakj"
}

variable "mysql_mail_username" {
  type        = string
  description = "The username for the MySQL mail user."
  default     = "botjobland@gmail.com"
}

variable "image-frontend-admin" {
  type        = string
  description = "Image for the Frontend Admin."
  default     = "183004895411.dkr.ecr.ap-southeast-1.amazonaws.com/ecs-job-land:fe-admin-job-3011"
}

variable "backend_url" {
  type        = string
  description = "The URL for the backend service."
  default     = "http://application-backend-service:8080"
}

variable "nextjs_url" {
  type        = string
  description = "The URL for the Next.js frontend service."
  default     = "http://frontend-jobland-service:3000"
}

variable "image-frontend-jobland" {
  type        = string
  description = "Image for the Frontend Jobland."
  default     = "183004895411.dkr.ecr.ap-southeast-1.amazonaws.com/ecs-job-land:fe-job"
}

variable "hostname" {
  type        = string
  description = "The hostname for the ECS service."
  default     = "0.0.0.0"
}

variable "next_public_fe_employee" {
  type        = string
  description = "The public URL for the employee frontend."
  default     = "http://admin.phuongcuong.click"
}

variable "task_role_arn" {
  type        = string
  description = "The ARN of the IAM role that the task can assume."
  default     = "arn:aws:iam::183004895411:role/ecsTaskRole-cuong"
}

variable "execution_role_arn" {
  type        = string
  description = "The ARN of the IAM role that the task can assume for execution."
  default     = "arn:aws:iam::183004895411:role/ecsTaskRole-cuong"
}

variable "backend_bucket" {
  type        = string
  description = "The name of the S3 bucket for Terraform state."
  default     = "cuong-123-terraform-state"
}

variable "backend_key" {
  type        = string
  description = "The key (path) within the S3 bucket for Terraform state."
  default     = "terraform.tfstate"
}

variable "dynamodb_table" {
  type        = string
  description = "The name of the DynamoDB table for Terraform state locking."
  default     = "cuong-123-terraform-lock"
}