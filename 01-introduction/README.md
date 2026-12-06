# 01 — Introduction

## What is Infrastructure as Code (IaC)?

Instead of clicking through a web console to create servers, buckets or queues,
you describe your infrastructure in **code** (configuration files). The code can be
versioned in git, reviewed by others, and replayed — the same infrastructure,
every time, on every machine.

## What is Terraform?

Terraform is the most widely used IaC tool. You write **declarative** configuration
files in HCL (HashiCorp Configuration Language):

```hcl
resource "aws_s3_bucket" "photos" {
  bucket = "my-photos-bucket"
}
```

- **Declarative**: you describe the *desired state*; Terraform figures out how to get there.
- **Providers**: plugins that talk to APIs — AWS, Azure, Kubernetes, Docker, ...
- **Workflow**: `terraform init` → `plan` (preview) → `apply` (create) → `destroy` (tear down).
- **State**: Terraform remembers what it created in a state file (`terraform.tfstate`).

## What is the AWS cloud simulator (LocalStack)?

[LocalStack](https://www.localstack.cloud/) is a **cloud service emulator** that runs
the AWS APIs locally in a Docker container. It behaves like the real AWS cloud, but
the endpoint is `http://localhost:4566` instead of e.g.
`https://s3.eu-central-1.amazonaws.com`. That lets you develop and test Terraform
code **without an AWS account and without any costs**.

> The free *Community* edition of LocalStack covers all services used in this repo
> (S3, SQS, SNS, DynamoDB, IAM, STS). There is a paid *Pro* edition with more services.

## Links & resources

| Topic | Link |
|---|---|
| Terraform homepage | https://www.terraform.io/ |
| Terraform documentation | https://developer.hashicorp.com/terraform |
| Terraform tutorials (official, hands-on) | https://developer.hashicorp.com/terraform/tutorials |
| HCL syntax reference | https://developer.hashicorp.com/terraform/language/syntax |
| Terraform Registry — AWS provider docs | https://registry.terraform.io/providers/hashicorp/aws/latest/docs |
| LocalStack homepage (AWS simulator) | https://www.localstack.cloud/ |
| LocalStack documentation | https://docs.localstack.cloud/ |
| AWS CLI documentation | https://docs.aws.amazon.com/cli/latest/userguide/cli-chap-welcome.html |
| What is IaC? (HashiCorp) | https://www.hashicorp.com/resources/what-is-infrastructure-as-code |
| AWS Free Tier (for real cloud later) | https://aws.amazon.com/free/ |

## How Terraform talks to the simulator

Terraform's AWS provider normally talks to the real AWS cloud. You can redirect it
to LocalStack by pointing the provider's `endpoints` at `http://localhost:4566` and
using dummy credentials (`test` / `test`) — see `02-basic-setup-terraform/provider.tf`.
To switch to the real AWS cloud later, you only remove those overrides; the rest of
your Terraform code stays the same.

## Next

Continue with `02-basic-setup-terraform` to install the tools and run your first
Terraform project against the simulator.
