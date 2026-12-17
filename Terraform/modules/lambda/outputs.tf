output "function_name" {
  description = "The name of the Lambda function."
  value       = aws_lambda_function.this.function_name
}

output "function_arn" {
  description = "The ARN of the Lambda function."
  value       = aws_lambda_function.this.arn
}

output "invoke_arn" {
  description = "The ARN to be used for invoking the Lambda function from API Gateway."
  value       = aws_lambda_function.this.invoke_arn
}

output "role_arn" {
  description = "The ARN of the IAM role created for the Lambda function."
  value       = aws_iam_role.lambda_role.arn
}

output "role_name" {
  description = "The name of the IAM role created for the Lambda function."
  value       = aws_iam_role.lambda_role.name
}

output "function_url" {
  description = "The HTTP URL endpoint for the Lambda function."
  value       = try(aws_lambda_function_url.this[0].function_url, "")
}

