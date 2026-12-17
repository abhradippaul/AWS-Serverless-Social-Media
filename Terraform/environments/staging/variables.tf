variable "environment" {
  description = "Environment Name (prod, staging, dev)"
  type        = string

  validation {
    condition     = contains(["prod", "staging", "dev"], var.environment)
    error_message = "Environment name must be prod, staging or dev"
  }
}

variable "project_name" {
  description = "Project Name"
  type        = string
  default     = "AWS-Serverless-Social-Media"
}

variable "repo_name" {
  description = "GitHub repository in owner/repository format"
  type        = string
  default     = "abhraddippaul/AWS-Serverless-Social-Media"
}
