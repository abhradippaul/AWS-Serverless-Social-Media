variable "function_name" {
  description = "A unique name for your Lambda Function."
  type        = string
}

variable "description" {
  description = "Description of what your Lambda Function does."
  type        = string
  default     = null
}

variable "handler" {
  description = "The function entrypoint in your code."
  type        = string
  default     = "index.handler"
}

variable "runtime" {
  description = "The identifier of the function's runtime."
  type        = string
  default     = "nodejs20.x"
}

variable "timeout" {
  description = "The amount of time your Lambda Function has to run in seconds."
  type        = number
  default     = 30
}

variable "memory_size" {
  description = "Amount of memory in MB your Lambda Function can use at runtime."
  type        = number
  default     = 128
}

variable "source_dir" {
  description = "The path to the folder containing the Lambda source code. If provided, the code will be zipped automatically."
  type        = string
  default     = null
}

variable "archive_output_path" {
  description = "The path where the generated zip file should be saved. Required if source_dir is set."
  type        = string
  default     = null
}

variable "local_existing_zip_path" {
  description = "Path to an already existing local zip file. Use this if you zip the function outside of Terraform."
  type        = string
  default     = null
}

variable "environment_variables" {
  description = "A map that defines environment variables for the Lambda function."
  type        = map(string)
  default     = {}
}

variable "custom_iam_policy_json" {
  description = "An optional IAM policy in JSON format to grant additional permissions to the Lambda execution role."
  type        = string
  default     = null
}

variable "log_retention_in_days" {
  description = "Specifies the number of days you want to retain log events in the specified log group."
  type        = number
  default     = 7
}

variable "tags" {
  description = "A mapping of tags to assign to the resources."
  type        = map(string)
  default     = {}
}

variable "create_function_url" {
  description = "Whether to create a Lambda Function URL."
  type        = bool
  default     = false
}

variable "function_url_auth_type" {
  description = "The type of authentication that the function URL uses. Valid values: NONE, AWS_IAM."
  type        = string
  default     = "NONE"
}

variable "function_url_cors" {
  description = "The CORS configuration for the function URL."
  type = object({
    allow_credentials = optional(bool)
    allow_headers     = optional(list(string))
    allow_methods     = optional(list(string))
    allow_origins     = optional(list(string))
    expose_headers     = optional(list(string))
    max_age           = optional(number)
  })
  default = null
}

