# IaC Cloud Examples — Terraform + LocalStack (AWS Cloud Simulator)

Hands-on examples for learning **Infrastructure as Code (IaC)** with **Terraform**
against a **local AWS cloud simulator ([LocalStack](https://www.localstack.cloud/))**.
Everything runs on your own machine in Docker — no AWS account, no credit card,
no cloud costs.

## Learning path

| Folder | What you learn |
|---|---|
| `01-introduction` | What IaC, Terraform and the AWS simulator are + links to official docs |
| `02-basic-setup-terraform` | Install the tools, start the simulator, run your first `terraform apply` |
| `03-basic-examples` | Create S3, SQS, SNS and DynamoDB resources and verify them with the AWS CLI |
| `04-modules-reusable` | Package resources into reusable Terraform modules |
| `05-mini-project-s3-to-sqs` | Small end-to-end project: an S3 upload triggers a message in an SQS queue |
| `06-next-steps` | Cleanup, state files, switching to real AWS, exercise ideas, more links |

## Prerequisites

- Docker Desktop (or Docker Engine)
- Terraform >= 1.5
- AWS CLI v2
- Git

Installation instructions: see `02-basic-setup-terraform/README.md`.

## Quickstart

```bash
# 1. start the AWS simulator (LocalStack) in Docker
cd 02-basic-setup-terraform
docker compose up -d

# 2. run your first Terraform project
terraform init
terraform plan
terraform apply        # confirm with "yes"

# 3. check the created bucket with the AWS CLI against the simulator
aws --endpoint-url=http://localhost:4566 s3 ls
```

## Repository layout

```
iac-cloud-examples/
├── README.md                     <- you are here
├── 01-introduction/              <- concepts + links (read first)
├── 02-basic-setup-terraform/     <- install, LocalStack via Docker, first bucket
├── 03-basic-examples/            <- S3, SQS, SNS, DynamoDB in one project
├── 04-modules-reusable/
│   ├── modules/
│   │   ├── s3_bucket/            <- reusable module: variables/main/outputs
│   │   └── sqs_queue/            <- reusable module: variables/main/outputs
│   └── example/                  <- root config that uses both modules
├── 05-mini-project-s3-to-sqs/    <- S3 event -> SQS message, reuses modules from 04
└── 06-next-steps/                <- cleanup, real AWS, exercises, resources
```

Each numbered folder is a self-contained Terraform project (except `01` and `06`,
which are documentation only). Work through them in order.

> Tip: every AWS CLI command in this repo runs against the local simulator.
> Define the alias `awslocal` (see folder `02`) to save typing:
> `alias awslocal='aws --endpoint-url=http://localhost:4566'`
