variable "bucket_name" {
  type        = string
  description = "The name of the S3 bucket."
}

variable "environment" {
  type        = string
  description = "The environment name (prod, staging, dev)."
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to the S3 bucket."
  default     = {}
}
