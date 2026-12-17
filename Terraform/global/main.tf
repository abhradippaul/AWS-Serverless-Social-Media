module "github_oidc_module" {
  source           = "./github-oidc"
  repo_name        = var.repo_name
  allowed_branches = var.allowed_branches
}

