output "s3_bucket_name" {
  value = aws_s3_bucket.site.bucket
}

output "sqs_queue_url" {
  value = aws_sqs_queue.tasks.url
}

output "sqs_queue_arn" {
  value = aws_sqs_queue.tasks.arn
}

output "sns_topic_arn" {
  value = aws_sns_topic.alerts.arn
}

output "dynamodb_table_name" {
  value = aws_dynamodb_table.students.name
}
