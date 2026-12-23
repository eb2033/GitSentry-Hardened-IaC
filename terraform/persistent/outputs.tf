# Step 4 needs these two values.
output "state_bucket" {
  value = aws_s3_bucket.tfstate.id
}

output "state_kms_key_arn" {
  value = aws_kms_key.tfstate.arn
}

output "gha_terraform_role_arn" {
  description = "Goes in a GitHub repository VARIABLE called AWS_ROLE_ARN (step 9)"
  value       = aws_iam_role.gha_terraform.arn
}
