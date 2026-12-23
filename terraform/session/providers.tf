provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      Project   = "fyp"
      Stack     = "session"
      ManagedBy = "terraform"
    }
  }
}
