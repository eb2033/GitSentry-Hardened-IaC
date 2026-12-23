variable "region" {
  description = "AWS region for every FYP resource"
  type        = string
  default     = "us-east-1"
}

variable "app_secret_names" {
  description = "Secret names to create under /fyp/app/ in Parameter Store"
  type        = set(string)
  default     = ["db_password", "api_token"]
}

variable "github_oidc_sub" {
  description = "Exact sub claim allowed to assume gha-terraform, copied from the print-sub run"
  type        = string

  # Refuses wildcards, and refuses anything that isn't the production environment.
  validation {
    condition     = can(regex("^repo:[^*]+:environment:production$", var.github_oidc_sub))
    error_message = "Paste the exact sub claim, ending in :environment:production, with no wildcards."
  }
}
