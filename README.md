# IaC Cloud Examples — Terraform + AWS Emulator (local AWS cloud simulator)

Hands-on examples for learning **Infrastructure as Code (IaC)** with **Terraform**
against the **AWS Emulator** — AWS's official local emulator of the AWS APIs
([docs](https://docs.aws.amazon.com/emulator/)). Everything runs on your own
machine in Docker — no AWS account, no credit card, no cloud costs.

## Learning path

| Folder | What you learn |
|---|---|
| `01-introduction` | What IaC, Terraform and the AWS Emulator are + links to official docs |
| `02-basic-setup-terraform` | Install the tools, start the emulator, run your first `terraform apply` |
| `03-basic-examples` | Create S3, SQS, SNS and DynamoDB resources and verify them with the AWS CLI |
| `04-modules-reusable` | Package resources into reusable Terraform modules |
| `05-mini-project-s3-to-sqs` | Small end-to-end project: an S3 upload triggers a message in an SQS queue |
| `06-mini-project-webservice` | Webshop-style mini project: reusable `webservice` module (ECR + EKS Fargate + Aurora PostgreSQL + API Gateway) with a demo usage |
| `07-next-steps` | Cleanup, state files, switching to real AWS, exercise ideas, more links |

## Prerequisites

- Docker Desktop (or Docker Engine) — used to run the AWS Emulator
- Terraform >= 1.5
- AWS CLI v2
- Git

Installation instructions: see `02-basic-setup-terraform/README.md`.

## Quickstart

```bash
# 1. build & start the AWS Emulator in Docker (first run builds the image)
cd 02-basic-setup-terraform
docker compose up --build -d

# 2. point this shell at the emulator (AWS_ENDPOINT_URL, certificate, dummy creds)
source emulator-env.sh

# 3. run your first Terraform project
terraform init
terraform plan
terraform apply        # confirm with "yes"

# 4. check the created bucket with the AWS CLI — it now talks to the emulator
aws s3 ls
```

## Repository layout

```
iac-cloud-examples/
├── README.md                     <- you are here
├── 01-introduction/              <- concepts + links (read first)
├── 02-basic-setup-terraform/     <- install, AWS Emulator via Docker, first bucket
│   ├── Dockerfile                <- official image recipe from the AWS docs
│   ├── docker-compose.yml        <- builds the image, publishes 127.0.0.1:9297
│   └── emulator-env.sh           <- source this to point your shell at the emulator
├── 03-basic-examples/            <- S3, SQS, SNS, DynamoDB in one project
├── 04-modules-reusable/
│   ├── modules/
│   │   ├── s3_bucket/            <- reusable module: variables/main/outputs
│   │   └── sqs_queue/            <- reusable module: variables/main/outputs
│   └── example/                  <- root config that uses both modules
├── 05-mini-project-s3-to-sqs/    <- S3 event -> SQS message, reuses modules from 04
├── 06-mini-project-webservice/
│   ├── modules/webservice/       <- reusable module: VPC, ECR, EKS Fargate, Aurora PostgreSQL, API Gateway
│   └── demo/                     <- example project that uses the module
└── 07-next-steps/                <- cleanup, real AWS, exercises, resources
```

Each numbered folder is a self-contained Terraform project (except `01` and `06`,
which are documentation only). Work through them in order.

> Tip: after `source 02-basic-setup-terraform/emulator-env.sh`, plain `aws ...`
> commands run against the emulator on `https://127.0.0.1:9297`, not against AWS.
