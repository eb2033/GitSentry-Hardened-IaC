# The baseline pipeline's "traditional" credential: an IAM user with a static access key.
# The baseline's plan only describes new resources and reads nothing from AWS, so the
# permissions it needs are none at all. The key still counts for RQ4: a compromised step
# can capture it, and it never expires.
#
# There is deliberately no aws_iam_access_key resource: Terraform would store the
# secret key in state. The key is created from the CLI instead.
resource "aws_iam_user" "baseline_ci" {
  # checkov:skip=CKV_AWS_273: this static-key user is the baseline being measured
  name = "baseline-ci"
}
