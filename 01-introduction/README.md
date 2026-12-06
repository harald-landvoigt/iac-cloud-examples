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

## What is the AWS cloud simulator (AWS Emulator)?

The [AWS Emulator](https://docs.aws.amazon.com/emulator/) is AWS's **official local
emulator of the AWS APIs**. It runs on your own machine (in Docker or as a Linux
package) and serves all AWS services on **one HTTPS endpoint, `https://127.0.0.1:9297`**.
It keeps the resources you create in memory and even rejects invalid calls with the
same errors as real AWS — so you can develop and test **without an AWS account and
without any costs**. Your requests go to the emulator, never to AWS.

> Not every API is emulated yet: an unimplemented operation returns HTTP 501
> `NotImplemented`. AWS publishes per-service *fidelity scores* with every release:
> https://github.com/aws/aws-emulator/releases

## Links & resources

AWS Emulator (the local AWS cloud simulator):

| Topic | Link |
|---|---|
| AWS Emulator documentation home | https://docs.aws.amazon.com/emulator/ |
| User guide — what is AWS Emulator | https://docs.aws.amazon.com/emulator/latest/userguide/what-is-service.html |
| Getting started (Docker / Linux / AI agent) | https://docs.aws.amazon.com/emulator/latest/userguide/getting-started.html |
| Getting started with Docker | https://docs.aws.amazon.com/emulator/latest/userguide/getting-started-docker.html |
| Pointing the AWS CLI / SDKs at the emulator | https://docs.aws.amazon.com/emulator/latest/userguide/point-sdk-to-emulator.html |
| Command-line reference (`--auth`, ports, files) | https://docs.aws.amazon.com/emulator/latest/userguide/cli-reference.html |
| Fidelity scores per release | https://github.com/aws/aws-emulator/releases |
| AWS Emulator on GitHub | https://github.com/aws/aws-emulator |
| Product page | https://aws.amazon.com/products/developer-tools/emulator/ |

Terraform and AWS:

| Topic | Link |
|---|---|
| Terraform homepage | https://www.terraform.io/ |
| Terraform documentation | https://developer.hashicorp.com/terraform |
| Terraform tutorials (official, hands-on) | https://developer.hashicorp.com/terraform/tutorials |
| HCL syntax reference | https://developer.hashicorp.com/terraform/language/syntax |
| Terraform Registry — AWS provider docs | https://registry.terraform.io/providers/hashicorp/aws/latest/docs |
| AWS CLI documentation | https://docs.aws.amazon.com/cli/latest/userguide/cli-chap-welcome.html |
| What is IaC? (HashiCorp) | https://www.hashicorp.com/resources/what-is-infrastructure-as-code |
| AWS Free Tier (for real cloud later) | https://aws.amazon.com/free/ |

## How Terraform talks to the emulator

Terraform's AWS provider normally talks to the real AWS cloud. You can redirect it
to the emulator by pointing the provider's `endpoints` at `https://127.0.0.1:9297`
— see `02-basic-setup-terraform/provider.tf`. Two emulator specifics:

- the emulator serves **HTTPS with its own certificate**, so the provider sets
  `insecure = true` (fine for a local test endpoint; never do this against real AWS);
- in this repo the emulator is started with `--auth off`, so the dummy credentials
  `test` / `test` are accepted.

To switch to the real AWS cloud later, you only remove those overrides; the rest of
your Terraform code stays the same.

## Next

Continue with `02-basic-setup-terraform` to install the tools and run your first
Terraform project against the emulator.
