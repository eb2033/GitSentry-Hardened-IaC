variable "region" {
  description = "The AWS region to deploy resources in."
  default     = "eu-west-1"
  nullable    = false
  type        = string

}

variable "github_repo" {
  description = "The one repository allowed to use gha-terraform, written as owner/name"
  type        = string

  #Refuses wildcards such as owner/*, blocking other repos from using the role
  validation {
    condition     = can(regex("^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$", var.github_repo))
    error_message = "Use owner/name, with no wildcards."
  }
}

variable "github_environment" {
  description = "The github environment that will be allowed to use gha-terraform"
  default     = "fyp-aws"
  nullable    = false
  type        = string
}

variable "app_secret_names" {
  description = "The names of the secrets that will be created under /fyp/app in Parameter Store."
  type        = set(string)
  default     = ["db_password", "api_token"]
}
