# 03 — Basic examples: S3, SQS, SNS, DynamoDB

One Terraform project that creates four typical AWS resources in the local
emulator. Each resource group lives in its own file:

| File | Resources | What it is |
|---|---|---|
| `s3.tf` | `aws_s3_bucket` + `aws_s3_object` | Object storage: a bucket containing an `index.html` |
| `sqs.tf` | `aws_sqs_queue` | Message queue |
| `sns.tf` | `aws_sns_topic` + `aws_sns_topic_subscription` | Pub/sub topic that forwards messages to the SQS queue |
| `dynamodb.tf` | `aws_dynamodb_table` | NoSQL database table |

`provider.tf` is the same AWS Emulator configuration as in folder `02`
(every example folder in this repo is a standalone Terraform project).

## Run

```bash
# make sure the emulator is running and your shell points at it:
#   cd 02-basic-setup-terraform && docker compose up --build -d && source emulator-env.sh

cd 03-basic-examples
terraform init
terraform apply        # confirm with "yes"
```

## Verify with the AWS CLI (against the emulator)

Run these **after** `source 02-basic-setup-terraform/emulator-env.sh` — then plain
`aws` commands talk to the emulator. Use the outputs of `terraform apply`
(or `terraform output`) for the URLs/ARNs.

```bash
# S3: list buckets and objects
aws s3 ls
aws s3 ls s3://htl-demo-static-site/
aws s3 cp s3://htl-demo-static-site/index.html -    # print the file content

# SQS: send and receive a message
aws sqs list-queues
aws sqs send-message --queue-url <queue_url> --message-body "Hello SQS"
aws sqs receive-message --queue-url <queue_url>

# SNS: publish to the topic — the message lands in the queue
aws sns list-topics
aws sns publish --topic-arn <topic_arn> --message "Hello SNS"
aws sqs receive-message --queue-url <queue_url>

# DynamoDB: put and read an item
aws dynamodb list-tables
aws dynamodb put-item --table-name htl-students \
  --item '{"id": {"S": "1"}, "name": {"S": "Ada Lovelace"}, "class": {"S": "5AHIF"}}'
aws dynamodb scan --table-name htl-students
```

## Clean up

```bash
terraform destroy
```
