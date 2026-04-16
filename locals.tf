locals {
  bucket_names = {
    media       = "${var.bucket_prefix}-media"
    uploads     = "${var.bucket_prefix}-user-uploads"
    thumbnails  = "${var.bucket_prefix}-thumbnails"
  }
}