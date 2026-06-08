variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
}

variable "public_subnet_cidr" {
  description = "CIDR block for Public Subnet"
  type        = string
}

variable "private_subnet_cidr_a" {
  description = "CIDR block for Private Subnet A"
  type        = string
}

variable "private_subnet_cidr_b" {
  description = "CIDR block for Private Subnet B"
  type        = string
}