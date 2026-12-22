# 06 — Mini project: webservice (ECR + EKS Fargate + Aurora PostgreSQL + API Gateway)

A bigger project that shows how a **reusable module** models a whole webservice
stack. The module lives in `modules/webservice/`, the demo that uses it in `demo/`.

## Architecture

```
              ┌─────────────┐    ┌─────────────────────────────┐    ┌─────────────────┐
  internet ──►│ API Gateway │───►│ EKS cluster (Fargate)       │───►│ Aurora          │
              │ (HTTP API)  │    │  pod: webservice container  │    │ PostgreSQL      │
              └─────────────┘    │  image from ECR             │    │ (RDS, Serverless│
                                 └─────────────────────────────┘    │  v2)            │
                                                                    └─────────────────┘
```

| Service | Terraform resource | What it is |
|---|---|---|
| ECR | `aws_ecr_repository` | Docker image registry — stores the container image of the webservice |
| EKS Fargate | `aws_eks_cluster` + `aws_eks_fargate_profile` | Kubernetes that runs your containers **without you managing servers** (Fargate = serverless compute for pods) |
| Aurora PostgreSQL | `aws_rds_cluster` (engine `aurora-postgresql`, Serverless v2) | Relational database, wire-compatible with PostgreSQL |
| API Gateway | `aws_apigatewayv2_api` + integration + route + stage | Public HTTPS endpoint in front of the webservice |
| VPC | `aws_vpc` + 2 public + 2 private subnets + internet gateway | Network that EKS Fargate and the database live in (private subnets for Fargate & Aurora) |

The module also creates the IAM roles EKS needs (cluster role, Fargate pod
execution role) and a security group for the database.

## Layout

```
06-mini-project-webservice/
├── modules/webservice/
│   ├── variables.tf    # inputs: name prefix, VPC CIDR, AZs, DB credentials, capacity, tags
│   ├── main.tf         # all resources
│   └── outputs.tf      # names, endpoints, URLs
└── demo/               # a root project that uses the module once
    ├── provider.tf     # AWS Emulator provider config (as in folder 02)
    ├── variables.tf    # e.g. the DB master password (sensitive — Terraform prompts for it)
    ├── main.tf         # module "webservice" { source = "../modules/webservice" ... }
    └── outputs.tf
```

## Run

```bash
# 1. emulator running + shell pointed at it (see folder 02)
cd 02-basic-setup-terraform && docker compose up --build -d && source emulator-env.sh

# 2. deploy the demo
cd 06-mini-project-webservice/demo
terraform init
terraform apply    # prompts for db_master_password — or create a gitignored terraform.tfvars:
                   #   db_master_password = "demo-only-password"
```

## Verify with the AWS CLI (against the emulator)

```bash
aws ec2 describe-vpcs
aws ecr describe-repositories
aws eks describe-cluster --name <eks_cluster_name>
aws eks list-fargate-profiles --cluster-name <eks_cluster_name>
aws rds describe-db-clusters
aws apigatewayv2 get-apis
aws apigatewayv2 get-routes --api-id <api_id>
```

## Important: what the emulator does — and does not do

The AWS Emulator emulates the **AWS control plane APIs**: creating, describing and
deleting resources works and keeps state. It does **not** run real workloads:

- Fargate pods are **not actually started** (no real Kubernetes compute),
- the Aurora database **does not accept connections**,
- invoking the API Gateway URL is a data-plane call and may return `NotImplemented` (HTTP 501).

All these services (EC2, ECR, EKS, RDS, API Gateway v2, IAM, STS) are covered by the
emulator's fidelity tests — check which operations your release supports:
https://github.com/aws/aws-emulator/releases

## The same module against real AWS

Only `demo/provider.tf` changes (remove `endpoints`, `insecure`, dummy credentials —
see `07-next-steps`). The real flow then is:

```bash
# build & push the container image to ECR
aws ecr get-login-password | docker login --username AWS --password-stdin <ecr_repository_url>
docker build -t <ecr_repository_url>:latest .
docker push <ecr_repository_url>:latest

# run the container on the Fargate cluster
kubectl apply -f k8s-deployment.yaml      # deployment uses the image from ECR

# the app connects to the database via the db_cluster_endpoint output
```

> Real AWS costs money: EKS (~$0.10/h) plus Aurora Serverless v2 per-second billing,
> and both take ~10–20 minutes to create. Always `terraform destroy` afterwards.

## Clean up

```bash
cd 06-mini-project-webservice/demo
terraform destroy
```
