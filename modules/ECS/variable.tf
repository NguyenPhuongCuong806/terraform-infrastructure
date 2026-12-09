variable "mysql_database" {
  type = string
  description = "The name of the MySQL database to create."
}

variable "mysql_root_password" {
  type = string
  description = "The root password for the MySQL database."
}

variable "image-mysql" {
    type = string
    description = "The AMI ID for the MySQL instance."
}

variable "image-backend" {
    type = string
    description = "The AMI ID for the backend instance."
}

variable "cors_allowed_origins" {
    type = string
    description = "A list of allowed origins for CORS."
}

variable "folder_upload_file" {
    type = string
    description = "The folder path for uploading files."
}

variable "job_pass_word_social" {
    type = string
    description = "The password for social jobs."
}

variable "job_upload_file_base_uri" {
    type = string
    description = "The base URI for uploading files."
}

variable "job_datasource_url" {
    type = string
    description = "The datasource URL for the job."
}

variable "job_datasource_username" {
    type = string
    description = "The datasource username for the job."
}

variable "spring_jpa_hibernate_ddl_auto" {
    type = string
    description = "The Hibernate DDL auto configuration for Spring JPA."
}

variable "mysql_mail_password" {
    type = string
    description = "The password for the MySQL mail user."
}

variable "mysql_mail_username" {
    type = string
    description = "The username for the MySQL mail user."
}

variable "image-frontend-admin" {
    type = string
    description = "The AMI ID for the frontend admin instance."
}

variable "backend_url" {
    type = string
    description = "The URL for the backend service."
}

variable "nextjs_url" {
    type = string
    description = "The URL for the Next.js frontend service."
}

variable "image-frontend-jobland" {
    type = string
    description = "The AMI ID for the frontend Jobland instance."
}

variable "hostname" {
    type = string
    description = "The hostname for the ECS service."
}

variable "next_public_fe_employee" {
    type = string
    description = "The public URL for the employee frontend."

}

variable "subnet_public_ids" {
    type = list(string)
    description = "A list of public subnet IDs for the ECS service."
}

variable "subnet_private_ids" {
    type = list(string)
    description = "A list of private subnet IDs for the ECS service."
}

variable "security_group_storage_ids" {
    type = list(string)
    description = "A list of security group IDs for the storage service."
}

variable "security_group_backend_ids" {
    type = list(string)
    description = "A list of security group IDs for the backend service."
}

variable "security_group_frontend_ids" {
    type = list(string)
    description = "A list of security group IDs for the frontend service."
}

variable "target_group_arn_frontend" {
    type = string
    description = "The ARN of the frontend target group for the ECS service."
}

variable "target_group_arn_frontend_admin" {
    type = string
    description = "The ARN of the frontend admin target group for the ECS service."
}

variable "task_role_arn" {
    type = string
    description = "The ARN of the task role for the ECS service."
}

variable "execution_role_arn" {
    type = string
    description = "The ARN of the execution role for the ECS service."
}