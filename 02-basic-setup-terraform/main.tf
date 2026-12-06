# Our first resource: an S3 bucket in the local AWS Emulator.
resource "aws_s3_bucket" "first_bucket" {
  bucket = "htl-demo-first-bucket"
}
