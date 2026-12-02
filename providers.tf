#
# File that defines the Terraform providers
#

# define the AWS provider and the region the deployment shall be executed in
provider "aws" {
  region = var.aws_region # default and constraint from awsacademy is us-east-1
}
