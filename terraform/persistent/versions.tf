terraform {
  # The versions of Terraform and providers required to run this configuration.
  required_version = ">= 1.11.0"
  required_providers {
    aws = {
      version = ">= 2.7.0"
      source  = "hashicorp/aws"
    }
  }
}