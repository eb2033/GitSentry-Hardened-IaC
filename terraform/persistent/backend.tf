# Where Terraform keeps the state for this stack.
# A backend block can't use variables, so the values are typed in directly.
terraform {
  backend "s3" {
    bucket = "fyp-tfstate-541528776810"     # from: terraform output -raw state_bucket
    key    = "persistent/terraform.tfstate" # the file's path inside the bucket
    region = "us-east-1"

    encrypt = true
    # Without this line, the backend asks S3 for its default AES256 encryption
    # instead of KMS key.
    kms_key_id = "arn:aws:kms:us-east-1:541528776810:key/df1f69eb-a6ef-48dd-a706-d9409835ef37" # from: terraform output -raw state_kms_key_arn

    # Locks with a small .tflock file next to the state. No DynamoDB table needed.
    use_lockfile = true
  }
}
