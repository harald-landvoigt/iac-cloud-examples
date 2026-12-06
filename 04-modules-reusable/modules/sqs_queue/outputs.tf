output "queue_name" {
  description = "Name of the queue"
  value       = aws_sqs_queue.this.name
}

output "queue_url" {
  description = "URL clients use to send/receive messages"
  value       = aws_sqs_queue.this.url
}

output "queue_arn" {
  description = "ARN of the queue (needed e.g. for SNS subscriptions or policies)"
  value       = aws_sqs_queue.this.arn
}
