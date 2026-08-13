terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

module "iam_role_example" {
  source = "../../"

  role_name        = "example-ssm-ec2-role"
  trusted_services = ["ec2.amazonaws.com"]

  managed_policy_arns = [
    "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  ]

  tags = {
    Environment = "example"
  }
}

output "role_arn" {
  value = module.iam_role_example.role_arn
}

output "role_name" {
  value = module.iam_role_example.role_name
}
