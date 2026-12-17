module "s3_bucket_dev" {
  source      = "../../modules/s3_bucket"
  environment = var.environment
  bucket_name = "${var.environment}-${var.project_name}-bucket-terraform"
}
