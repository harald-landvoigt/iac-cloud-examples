output "bucket_names" {
  description = "Both buckets created from the same module"
  value       = [module.logs_bucket.bucket_name, module.images_bucket.bucket_name]
}

output "events_queue_url" {
  value = module.events_queue.queue_url
}

output "events_queue_arn" {
  value = module.events_queue.queue_arn
}
