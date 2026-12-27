variable "aws_region"{
  type = string
  default = "us-east-1"
  description = "aws region"
}

variable "project_name" {
  type = string
  description = "Name of the Project"
}

variable "vpc_cidr" {
  type = string
  description = "VPC CIDR block"
}

variable "public_subnet_cidrs" {
  type = list(string)
  description = "Public Subnet CIDRs"
}

variable "private_subnet_cidrs" {
  type = list(string)
  description = "Private Subnet CIDRs"
}

variable "availability_zones" {
  type = list(string)
  description = "Availability Zones"
}

