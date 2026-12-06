# SNS — pub/sub topic ...
resource "aws_sns_topic" "alerts" {
  name = "htl-demo-alerts"
}

# ... that forwards every published message to the SQS queue from sqs.tf
resource "aws_sns_topic_subscription" "alerts_to_queue" {
  topic_arn = aws_sns_topic.alerts.arn
  protocol  = "sqs"
  endpoint  = aws_sqs_queue.tasks.arn
}
