variable "security_group_ids" {
  type = list(string)
  description = "A list of security group IDs to associate with the load balancer."
}

variable "subnet_ids" {
  type = list(string)
  description = "A list of subnet IDs to associate with the load balancer."
}

variable "vpc_id" {
  type = string
  description = "The ID of the VPC in which to create the load balancer."
}

variable "admin_domain_name" {
    type = string
    description = "The domain name for the admin interface of the load balancer."
}

variable "domain_name" {
    type = string
    description = "The domain name for the main interface of the load balancer."
}