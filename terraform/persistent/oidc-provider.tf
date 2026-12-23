# Tells AWS to accept tokens issued by GitHub Actions.
# Your account can have only one provider for this URL.
resource "aws_iam_openid_connect_provider" "github" {
  url            = "https://token.actions.githubusercontent.com"
  client_id_list = ["sts.amazonaws.com"] # the audience GitHub's AWS action asks for
}
