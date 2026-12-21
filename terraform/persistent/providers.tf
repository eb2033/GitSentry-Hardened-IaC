provider "aws" {
  region = "eu-west-1"
  default_tags {
    tags = {
      Project   = "FYP"
      Stack     = "persistent"
      Owner     = "GeorgyB"
      ManagedBy = "Terraform"
    }
  }
}