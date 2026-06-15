# AWS Lambda Terraform Module

This module packages and deploys a Node.js/TypeScript application (or any other runtime) as an AWS Lambda function, including IAM roles, execution policies, and CloudWatch log groups.

## Features

- **Automatic Zipping**: Leverages the `archive` provider to package source directories dynamically.
- **IAM Configurations**: Generates execution roles with AWSLambdaBasicExecutionRole permissions by default.
- **Custom Policies**: Allows specifying additional IAM policy JSON blocks for database, S3, or SQS access.
- **Log Management**: Manages dedicated CloudWatch log groups with configurable retention.

## Usage

```hcl
module "auth_lambda" {
  source = "./modules/lambda"

  function_name       = "auth-service"
  description         = "Express Auth Microservice running as a Lambda function"
  handler             = "index.handler"
  runtime             = "nodejs20.x"
  source_dir          = "${path.module}/../code/apps/auth/dist"
  archive_output_path = "${path.module}/../code/apps/auth/dist.zip"

  environment_variables = {
    NODE_ENV = "production"
  }

  tags = {
    Environment = "dev"
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| `function_name` | A unique name for your Lambda Function. | `string` | n/a | yes |
| `description` | Description of what your Lambda Function does. | `string` | `null` | no |
| `handler` | The function entrypoint in your code. | `string` | `"index.handler"` | no |
| `runtime` | The identifier of the function's runtime. | `string` | `"nodejs20.x"` | no |
| `timeout` | The amount of time your Lambda Function has to run in seconds. | `number` | `30` | no |
| `memory_size` | Amount of memory in MB your Lambda Function can use at runtime. | `number` | `128` | no |
| `source_dir` | The path to the folder containing the Lambda source code. If provided, the code will be zipped automatically. | `string` | `null` | no |
| `archive_output_path` | The path where the generated zip file should be saved. Required if `source_dir` is set. | `string` | `null` | no |
| `local_existing_zip_path` | Path to an already existing local zip file. Use this if you zip the function outside of Terraform. | `string` | `null` | no |
| `environment_variables` | A map that defines environment variables for the Lambda function. | `map(string)` | `{}` | no |
| `custom_iam_policy_json` | An optional IAM policy in JSON format to grant additional permissions. | `string` | `null` | no |
| `log_retention_in_days` | Specifies the number of days you want to retain log events in CloudWatch. | `number` | `7` | no |
| `tags` | A mapping of tags to assign to the resources. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| `function_name` | The name of the Lambda function. |
| `function_arn` | The ARN of the Lambda function. |
| `invoke_arn` | The ARN to be used for invoking the Lambda function from API Gateway. |
| `role_arn` | The ARN of the IAM role created for the Lambda function. |
| `role_name` | The name of the IAM role created for the Lambda function. |
