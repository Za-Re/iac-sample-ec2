terraform {
  # A range, so you can validate on a laptop with a newer Terraform.
  # The pipeline always installs the exact version written in .terraform-version.
  required_version = ">= 1.16.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0.0, < 7.0.0"
    }
  }

  # Partial backend: bucket, key and region are passed at init by the pipeline, never baked in.
  backend "s3" {
    encrypt      = true
    use_lockfile = true # native S3 lock, no DynamoDB
  }
}

provider "aws" {
  region = var.region

  # Every resource gets an Environment tag. Good practice, and some organizations require it.
  default_tags {
    tags = { Environment = var.environment }
  }
  # No profile: credentials come from OIDC in the pipeline.
}
