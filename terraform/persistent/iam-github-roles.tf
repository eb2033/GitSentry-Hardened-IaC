# ---- Trust policy: who can assume the role ----
data "aws_iam_policy_document" "gha_trust" {
  statement {
    actions = ["sts:AssumeRoleWithWebIdentity"]

    principals {
      type        = "Federated"
      identifiers = [aws_iam_openid_connect_provider.github.arn]
    }

    # The token was issued for AWS
    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values   = ["sts.amazonaws.com"]
    }

    # ...by a job in exactly this repository and this environment
    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:sub"
      values   = [var.github_oidc_sub]
    }
  }
}

# ---- Permissions policy: read-only, enough for a plan. Step 14 replaces this block. ----
data "aws_iam_policy_document" "gha_session" {
  statement {
    sid       = "ListStateBucket"
    actions   = ["s3:ListBucket"]
    resources = [aws_s3_bucket.tfstate.arn]
  }

  statement {
    sid       = "ReadSessionState"
    actions   = ["s3:GetObject"]
    resources = ["${aws_s3_bucket.tfstate.arn}/session/*"]
  }

  statement {
    sid       = "DecryptState"
    actions   = ["kms:Decrypt", "kms:DescribeKey"]
    resources = [aws_kms_key.tfstate.arn]
  }

  statement {
    sid       = "DescribeEc2InRegion"
    actions   = ["ec2:Describe*"]
    resources = ["*"]
    condition {
      test     = "StringEquals"
      variable = "aws:RequestedRegion"
      values   = [var.region]
    }
  }
}

resource "aws_iam_role" "gha_terraform" {
  name                 = local.gha_role_name
  description          = "GitHub Actions (fyp-iac, production) runs the session stack"
  assume_role_policy   = data.aws_iam_policy_document.gha_trust.json
  max_session_duration = 3600 # credentials last at most 1 hour
}

resource "aws_iam_role_policy" "gha_session" {
  name   = "session-stack"
  role   = aws_iam_role.gha_terraform.id
  policy = data.aws_iam_policy_document.gha_session.json
}
