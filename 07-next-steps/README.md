# 06 — Next steps

## Clean up

```bash
# in every project folder (02, 03, 04/example, 05, 06/demo):
terraform destroy

# stop the emulator:
cd 02-basic-setup-terraform
docker compose down
# note: the emulator keeps all resources in memory — they are gone after the stop
```

## The state file — important

Terraform stores what it created in `terraform.tfstate`:

- Never edit it by hand.
- Never commit it to git (see `.gitignore` in the repo root) — it can contain secrets.
- In a team, use a **remote backend** (e.g. an S3 bucket + DynamoDB lock table) so
  everyone shares one state.

## AWS Emulator notes

- All resources are **in memory**: restart the emulator (`docker compose down && up`)
  for a clean state.
- The emulator listens on `https://127.0.0.1:9297` only. It normally requires SigV4
  signatures with generated keys; this repo starts it with `--auth off` for
  simplicity (see https://docs.aws.amazon.com/emulator/latest/userguide/security.html).
- Not every API is emulated yet — an unimplemented operation returns HTTP 501
  `NotImplemented`. Check the per-service fidelity scores per release:
  https://github.com/aws/aws-emulator/releases
- Docs: https://docs.aws.amazon.com/emulator/ · GitHub: https://github.com/aws/aws-emulator

## From the emulator to the real AWS cloud

The only difference is the provider configuration. In `provider.tf`:

1. Remove the `endpoints { ... }` block, the `skip_*` flags, `insecure` and `s3_use_path_style`.
2. Remove `access_key` / `secret_key` — use real AWS credentials instead
   (`aws configure`, or better an IAM role / AWS SSO).
3. Keep the rest of your Terraform code unchanged — that is the power of IaC.

```hcl
provider "aws" {
  region = "eu-central-1"   # e.g. Frankfurt
}
```

> Real AWS costs money. Always run `terraform destroy` when you are done, and use
> the AWS Free Tier where possible.

## Exercise ideas

1. Add a second DynamoDB table with a **numeric** key and insert items via the CLI.
2. Write a module for "SNS topic + SQS subscription" (alerting) and use it in folder `05`.
3. Pretty-print the SQS notification message from folder `05` with `jq`.
4. Parameterize folder `05` with `variables.tf` and a `terraform.tfvars` file
   (bucket name, queue name).
5. Extend the `s3_bucket` module with `aws_s3_bucket_public_access_block` to block
   public access.

## More resources

- AWS Emulator docs: https://docs.aws.amazon.com/emulator/
- AWS Emulator on GitHub: https://github.com/aws/aws-emulator
- Terraform tutorials (official): https://developer.hashicorp.com/terraform/tutorials
- Terraform Registry — ready-made community modules: https://registry.terraform.io/
- AWS CLI command reference: https://docs.aws.amazon.com/cli/latest/reference/
- AWS workshops: https://aws.amazon.com/workshops/
- AWS Builder's Library: https://aws.amazon.com/builders-library/
