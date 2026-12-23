# Which Terraform and provider versions this code works with.
terraform {
  # 1.10 added S3 native state locking, 1.11 added write-only arguments (value_wo)
  required_version = ">= 1.11.0"

  required_providers {
    aws = {
      source = "hashicorp/aws"
      # Any 6.x from 6.8 up. 6.8 is a safe floor for value_wo on aws_ssm_parameter
      # (still to verify in the registry). The exact version is recorded in .terraform.lock.hcl.
      version = ">= 6.8, < 7.0"
    }
  }
}
