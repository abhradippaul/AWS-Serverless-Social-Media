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

variable "allowed_branches" {
  description = "List of GitHub branches allowed to assume the OIDC role (supports wildcards)"
  type        = list(string)
  default     = ["main", "staging", "dev"]
}

variable "allow_pull_requests" {
  description = "Whether pull_request workflows can assume the OIDC role (e.g. for terraform plan)"
  type        = bool
  default     = true
}
