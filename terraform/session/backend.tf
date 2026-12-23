# Same bucket and key as the persistent stack, but a different file.
# gha-terraform can only reach objects under session/.
terraform {
  backend "s3" {
    bucket       = "fyp-tfstate-541528776810"
    key          = "session/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    kms_key_id   = "arn:aws:kms:us-east-1:541528776810:key/df1f69eb-a6ef-48dd-a706-d9409835ef37"
    use_lockfile = true
  }
}
