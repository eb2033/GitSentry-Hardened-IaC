data "aws_caller_identity" "current" {}

locals {
  account_id = data.aws_caller_identity.current.account_id

  app_param_arn     = "arn:aws:ssm:${var.region}:${local.account_id}:parameter/fyp/app"
  gha_role_name     = "gha-terraform"
  gha_role_arn      = "arn:aws:iam::${local.account_id}:role/gha-terraform"
  gha_boundary_name = "fyp-gha-terraform-boundary"
  gha_boundary_arn  = "arn:aws:iam::${local.account_id}:policy/fyp-gha-terraform-boundary"
}