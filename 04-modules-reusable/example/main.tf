# Two buckets from the SAME module, configured differently:
module "logs_bucket" {
  source             = "../modules/s3_bucket"
  bucket_name        = "htl-demo-logs"
  versioning_enabled = true
  tags = {
    Project     = "htl-demo"
    Environment = "local"
  }
}

module "images_bucket" {
  source      = "../modules/s3_bucket"
  bucket_name = "htl-demo-images"
}

module "events_queue" {
  source     = "../modules/sqs_queue"
  queue_name = "htl-demo-events"
  tags = {
    Project = "htl-demo"
  }
}
