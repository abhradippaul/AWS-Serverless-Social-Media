terraform {
  required_version = ">= 1.17.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.74.0"
    }
  }
}


provider "aws" {
  region  = "ap-south-1"
  profile = "pa-abhradip"

  default_tags {
    tags = {
      ManagedBy   = "Terraform",
      ProjectName = var.project_name
    }
  }
}
