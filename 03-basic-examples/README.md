# 03 — Basic examples: S3, SQS, SNS, DynamoDB

One Terraform project that creates four typical AWS resources in the local
simulator. Each resource group lives in its own file:

| File | Resources | What it is |
|---|---|---|
| `s3.tf` | `aws_s3_bucket` + `aws_s3_object` | Object storage: a bucket containing an `index.html` |
| `sqs.tf` | `aws_sqs_queue` | Message queue |
| `sns.tf` | `aws_sns_topic` + `aws_sns_topic_subscription` | Pub/sub topic that forwards messages to the SQS queue |
| `dynamodb.tf` | `aws_dynamodb_table` | NoSQL database table |

`provider.tf` is the same LocalStack configuration as in folder `02`
(every example folder in this repo is a standalone Terraform project).

## Run

```bash
cd 03-basic-examples
terraform init
terraform apply        # confirm with "yes"
```

## Verify with the AWS CLI (against the simulator)

Use the outputs of `terraform apply` (or `terraform output`) for the URLs/ARNs.

```bash
# S3: list buckets and objects
awslocal s3 ls
awslocal s3 ls s3://htl-demo-static-site/
awslocal s3 cp s3://htl-demo-static-site/index.html -    # print the file content

# SQS: send and receive a message
awslocal sqs list-queues
awslocal sqs send-message --queue-url <queue_url> --message-body "Hello SQS"
awslocal sqs receive-message --queue-url <queue_url>

# SNS: publish to the topic — the message lands in the queue
awslocal sns list-topics
awslocal sns publish --topic-arn <topic_arn> --message "Hello SNS"
awslocal sqs receive-message --queue-url <queue_url>

# DynamoDB: put and read an item
awslocal dynamodb list-tables
awslocal dynamodb put-item --table-name htl-students \
  --item '{"id": {"S": "1"}, "name": {"S": "Ada Lovelace"}, "class": {"S": "5AHIF"}}'
awslocal dynamodb scan --table-name htl-students
```

## Clean up

```bash
terraform destroy
```
