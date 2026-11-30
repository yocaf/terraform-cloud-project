data "aws_caller_identity" "current" {}

locals {
  bucket_name = "${var.name_prefix}-assets-${data.aws_caller_identity.current.account_id}"
}

# AWS Academy refuse s3:GetBucketObjectLockConfiguration, que la ressource
# aws_s3_bucket lit toujours. Le bucket est donc cree avec l'AWS CLI.
resource "terraform_data" "bucket" {
  input = local.bucket_name

  provisioner "local-exec" {
    command = "aws s3api create-bucket --bucket ${self.input} --region us-east-1"
  }

  provisioner "local-exec" {
    when    = destroy
    command = "aws s3 rb s3://${self.output} --region us-east-1"
  }
}

resource "aws_s3_bucket_public_access_block" "this" {
  bucket                  = terraform_data.bucket.output
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "this" {
  bucket = terraform_data.bucket.output
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "this" {
  bucket = terraform_data.bucket.output
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "this" {
  bucket = terraform_data.bucket.output

  rule {
    id     = "expire-anciennes-versions"
    status = "Enabled"
    filter {}

    noncurrent_version_expiration {
      noncurrent_days = 30
    }
  }

  depends_on = [aws_s3_bucket_versioning.this]
}
