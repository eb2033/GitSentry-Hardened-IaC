provider "aws" {
  region = var.region

  # These tags are added to every resource, so you can spot FYP resources in the console
  # and filter by them in Cost Explorer.
  default_tags {
    tags = {
      Project   = "fyp"
      Stack     = "persistent"
      ManagedBy = "terraform"
    }
  }
}
