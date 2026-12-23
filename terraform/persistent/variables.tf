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
