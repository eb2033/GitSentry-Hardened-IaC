# ---- Encryption key for the state ----
resource "aws_kms_key" "tfstate" {
  # checkov:skip=CKV2_AWS_64: the default key policy delegates to IAM, which is where access is controlled; a hand-written policy risks locking the account out of the key
  description             = "FYP Terraform state encryption"
  enable_key_rotation     = true # AWS rotates the key material every year
  deletion_window_in_days = 7    # a deleted key waits 7 days, so mistakes can be undone
}

# A friendly name for the key. It shows in the console as "fyp-tfstate".
resource "aws_kms_alias" "tfstate" {
  name          = "alias/fyp-tfstate"
  target_key_id = aws_kms_key.tfstate.key_id
}

# ---- The bucket ----
resource "aws_s3_bucket" "tfstate" {
  # checkov:skip=CKV_AWS_144: single-region student project; versioning covers recovery
  # checkov:skip=CKV_AWS_18: access logging needs a second bucket; configuration changes are in CloudTrail, object reads are not logged (accepted)
  # checkov:skip=CKV2_AWS_61: state files are a few kilobytes and old versions are kept for rollback
  # checkov:skip=CKV2_AWS_62: nothing would consume bucket event notifications
  # Bucket names are global across all of AWS; adding your account ID makes it unique.
  bucket = "fyp-tfstate-${local.account_id}"

  # Terraform will refuse to delete this bucket, even when asked to destroy everything.
  lifecycle {
    prevent_destroy = true
  }
}

# Turns off ACLs (an older permission system), so only policies decide access.
resource "aws_s3_bucket_ownership_controls" "tfstate" {
  bucket = aws_s3_bucket.tfstate.id
  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

# Keeps every old version of the state, so a broken state can be rolled back.
resource "aws_s3_bucket_versioning" "tfstate" {
  bucket = aws_s3_bucket.tfstate.id
  versioning_configuration {
    status = "Enabled"
  }
}

# Encrypts every object with your KMS key by default.
resource "aws_s3_bucket_server_side_encryption_configuration" "tfstate" {
  bucket = aws_s3_bucket.tfstate.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = aws_kms_key.tfstate.arn
    }
    bucket_key_enabled = true # fewer KMS calls, so a lower cost
  }
}

# Blocks every way of making the bucket or its objects public.
resource "aws_s3_bucket_public_access_block" "tfstate" {
  bucket                  = aws_s3_bucket.tfstate.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# The bucket policy: refuse any request that isn't over HTTPS.
data "aws_iam_policy_document" "tfstate_bucket" {
  statement {
    sid     = "DenyInsecureTransport"
    effect  = "Deny"
    actions = ["s3:*"]
    resources = [
      aws_s3_bucket.tfstate.arn,        # the bucket itself
      "${aws_s3_bucket.tfstate.arn}/*", # every object inside it
    ]
    principals {
      type        = "*"
      identifiers = ["*"]
    }
    condition {
      test     = "Bool"
      variable = "aws:SecureTransport"
      values   = ["false"]
    }
  }
}

resource "aws_s3_bucket_policy" "tfstate" {
  bucket = aws_s3_bucket.tfstate.id
  policy = data.aws_iam_policy_document.tfstate_bucket.json
  # Wait for the public access block first, so AWS checks the policy against it.
  depends_on = [aws_s3_bucket_public_access_block.tfstate]
}
