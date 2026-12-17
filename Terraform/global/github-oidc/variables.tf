variable "repo_name" {
  type        = string
  description = "Github repo name"
}

variable "allowed_branches" {
  type        = list(string)
  description = "List of GitHub branches allowed to assume the OIDC role (supports wildcards)"
  default     = ["main", "staging", "dev"]

  validation {
    condition     = length(var.allowed_branches) > 0
    error_message = "At least one branch must be specified in allowed_branches."
  }
}

variable "allow_pull_requests" {
  type        = bool
  description = "Whether pull_request workflows can assume the OIDC role (e.g. for terraform plan)"
  default     = true
}

variable "role_name" {
  type        = string
  description = "Name of the IAM role assumed by GitHub Actions"
  default     = "github_oidc_role"
}

variable "policy_name" {
  type        = string
  description = "Name of the CI deployment policy"
  default     = "ci-deploy-policy"
}

variable "policy_description" {
  type        = string
  description = "Description of the CI deployment policy"
  default     = "Policy used for deployments on CI"
}
