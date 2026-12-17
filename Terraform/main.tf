module "github_oidc_module" {
  source    = "./modules/github-oidc"
  repo_name = var.repo_name
}

# module "auth_lambda" {
#   source = "./modules/lambda"

#   function_name       = "auth-service"
#   description         = "Express Auth Microservice running as a Lambda function"
#   handler             = "index.handler"
#   runtime             = "nodejs24.x"
#   source_dir          = "${path.module}/../code/apps/auth/dist"
#   archive_output_path = "${path.module}/../code/apps/auth/dist.zip"

#   create_function_url    = true
#   function_url_auth_type = "NONE" # Public URL

#   function_url_cors = {
#     allow_credentials = true
#     allow_headers     = ["*"]
#     allow_methods     = ["*"]
#     allow_origins     = ["*"]
#     expose_headers    = ["*"]
#     max_age           = 86400
#   }

#   environment_variables = {
#     NODE_ENV = "production"
#     APP_ENV  = "production"
#   }

#   tags = {
#     Environment = var.environment
#     Project     = var.project_name
#     Component   = "Auth"
#   }
# }

