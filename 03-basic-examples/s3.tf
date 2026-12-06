# S3 — object storage: a bucket with one file in it
resource "aws_s3_bucket" "site" {
  bucket = "htl-demo-static-site"
}

resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.site.bucket
  key          = "index.html"
  content      = "<h1>Hello from Terraform + AWS Emulator</h1>"
  content_type = "text/html"
}
