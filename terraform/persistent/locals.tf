# Looks up the account you're logged in to. Reads only; creates nothing.
data "aws_caller_identity" "current" {}

locals {
  account_id = data.aws_caller_identity.current.account_id

  # These ARNs are built as plain text rather than read from the resources.
  # Some policies have to name a role or policy that itself refers back to them,
  # and plain text breaks that circle (a "dependency cycle" error otherwise).
  app_param_arn     = "arn:aws:ssm:${var.region}:${local.account_id}:parameter/fyp/app"
  gha_role_name     = "gha-terraform"
  gha_role_arn      = "arn:aws:iam::${local.account_id}:role/gha-terraform"
  gha_boundary_name = "fyp-gha-terraform-boundary"
  gha_boundary_arn  = "arn:aws:iam::${local.account_id}:policy/fyp-gha-terraform-boundary"
}
