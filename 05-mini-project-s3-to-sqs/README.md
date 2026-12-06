# 05 — Mini project: S3 upload → message in SQS

Goal: whenever a file is uploaded to an S3 bucket, a notification message appears
in an SQS queue. The bucket and queue are created with the **modules from folder
`04`**, so this project also shows how modules are reused across projects.

```
aws s3 cp file.txt s3://bucket/  →  S3 ObjectCreated event  →  SQS queue  →  aws sqs receive-message
```

## Files

- `provider.tf` — AWS Emulator provider config (as in folder `02`)
- `main.tf` — creates a bucket and a queue via the modules from `04`, then wires
  the S3 bucket notification to the queue
- `outputs.tf` — prints `bucket_name` and `queue_url`

## Run

```bash
# emulator running + shell pointed at it (see folder 02)
cd 05-mini-project-s3-to-sqs
terraform init
terraform apply        # confirm with "yes"
```

## Test it

```bash
# 1. upload a file to the bucket created by Terraform
echo "hello from HTL" > hello.txt
aws s3 cp hello.txt s3://<bucket_name>/hello.txt

# 2. a notification message should now be waiting in the queue
aws sqs receive-message --queue-url <queue_url>
```

The message body is JSON; it contains the bucket and the uploaded key under
`Records[0].s3.bucket.name` and `Records[0].s3.object.key` (`hello.txt`).
Pretty-print it with `jq`:

```bash
aws sqs receive-message --queue-url <queue_url> | jq -r '.Messages[0].Body' | jq
```

> If the emulator answers `PutBucketNotification` with `NotImplemented` (HTTP 501),
> your emulator version does not emulate S3 event notifications yet — check the
> fidelity scores for your release: https://github.com/aws/aws-emulator/releases

## Clean up

```bash
terraform destroy
```
