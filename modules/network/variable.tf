variable "vpc_cidr_block" {
  type = string
  description = "The CIDR block for the VPC."
}

variable "availability_zones" {
  type = list(string)
  description = "A list of availability zones in which to create subnets."
}

variable "private_subnet_cidr_blocks" {
  type = list(string)
  description = "A list of CIDR blocks for the private subnets."
}

variable "public_subnet_cidr_blocks" {
  type = list(string)
  description = "A list of CIDR blocks for the public subnets."
}