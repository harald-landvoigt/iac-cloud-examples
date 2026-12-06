# Reuse the modules from folder 04 — no resource code needed here.
module "uploads_bucket" {
  source             = "../04-modules-reusable/modules/s3_bucket"
  bucket_name        = "htl-demo-uploads"
  versioning_enabled = true
}

module "notifications_queue" {
  source     = "../04-modules-reusable/modules/sqs_queue"
  queue_name = "htl-demo-notifications"
}

# Allow S3 to send messages to our queue (mandatory in real AWS).
resource "aws_sqs_queue_policy" "allow_s3" {
  queue_url = module.notifications_queue.queue_url

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "AllowS3ToSend"
        Effect    = "Allow"
        Principal = { Service = "s3.amazonaws.com" }
        Action    = "sqs:SendMessage"
        Resource  = module.notifications_queue.queue_arn
        Condition = {
          ArnLike = { "aws:SourceArn" = module.uploads_bucket.bucket_arn }
        }
      }
    ]
  })
}

# S3 event notification: every newly created object sends a message to the queue.
resource "aws_s3_bucket_notification" "to_queue" {
  bucket = module.uploads_bucket.bucket_name

  queue {
    queue_arn = module.notifications_queue.queue_arn
    events    = ["s3:ObjectCreated:*"]
  }

  # the queue policy must exist before the notification, otherwise AWS rejects it
  depends_on = [aws_sqs_queue_policy.allow_s3]
}
