resource "aws_mskconnect_custom_plugin" "this" {

  name         = var.name
  description  = var.description
  content_type = "ZIP"

  location {

    s3 {

      bucket_arn = "arn:aws:s3:::${var.bucket_name}"
      file_key   = var.key

    }

  }

}