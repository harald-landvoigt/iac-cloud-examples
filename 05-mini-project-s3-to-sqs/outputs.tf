output "bucket_name" {
  description = "Upload files here to trigger a queue message"
  value       = module.uploads_bucket.bucket_name
}

output "queue_url" {
  description = "Receive notification messages from here"
  value       = module.notifications_queue.queue_url
}
