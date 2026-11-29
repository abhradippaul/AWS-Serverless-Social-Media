variable "repo_name" {
  type        = string
  description = "Github repo name"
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
