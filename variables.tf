#
# File that defines variables for the complete Terraform project
#

# AWS region to be used
variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "us-east-1"
}

# AWS instance type to be used for the webapp instances
variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

# List of availability zones that shall be used
variable "availability_zones" {
  description = "Availability zones for the subnets"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"] # can be extended for more subnets in VPC
}

# AWS VPC CIDR block definition
variable "vpc_cidr" {
  description = "CIDR block of the VPC"
  type        = string
  default     = "192.168.0.0/24"
}
