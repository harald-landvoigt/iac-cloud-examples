# DynamoDB — NoSQL table with a string primary key "id"
resource "aws_dynamodb_table" "students" {
  name         = "htl-students"
  billing_mode = "PAY_PER_REQUEST" # no provisioned capacity needed
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S" # S = string, N = number, B = binary
  }
}
