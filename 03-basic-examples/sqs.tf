# SQS — simple message queue
resource "aws_sqs_queue" "tasks" {
  name = "htl-demo-tasks-queue"
}
