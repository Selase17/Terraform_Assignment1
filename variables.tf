
# AWS region where all resources will be provisioned
variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "eu-central-1"
}

# CIDR block for the VPC — defines the overall IP address space
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

# CIDR block for the public subnet — must fall within vpc_cidr
variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

# CIDR block for the private subnet — must fall within vpc_cidr
variable "private_subnet_cidr" {
  description = "CIDR block for the private subnet"
  type        = string
  default     = "10.0.2.0/24"
}

# EC2 instance type — t3.micro is free-tier eligible
variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

# AMI ID for the EC2 instance — region-specific, defaults to Amazon Linux 2 in eu-central-1
variable "ami_id" {
  description = "AMI ID for the EC2 instance (Amazon Linux 2)"
  type        = string
  default     = "ami-051eaec1417c5d4ae" # eu-central-1 Amazon Linux 2 AMI
}
