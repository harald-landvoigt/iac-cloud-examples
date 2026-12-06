# 02 — Basic setup: Terraform + LocalStack

## 1. Install the tools

| Tool | Version | Download |
|---|---|---|
| Docker Desktop | latest | https://www.docker.com/products/docker-desktop/ |
| Terraform | >= 1.5 | https://developer.hashicorp.com/terraform/install |
| AWS CLI | v2 | https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html |
| Git | latest | https://git-scm.com/downloads |

Check the installation:

```bash
docker --version
terraform version
aws --version
git --version
```

## 2. Start the AWS cloud simulator (LocalStack)

LocalStack runs as a Docker container and exposes all AWS APIs on port **4566**.

```bash
cd 02-basic-setup-terraform
docker compose up -d
```

Check that it is running:

```bash
curl http://localhost:4566/_localstack/health
docker compose ps
```

> To stop it later: `docker compose down` (add `-v` to also delete its data).

## 3. Configure the AWS CLI for the simulator

```bash
aws configure
# AWS Access Key ID:     test
# AWS Secret Access Key: test
# Default region name:   us-east-1
# Default output format: json
```

Handy alias — add it to your shell profile (`~/.bashrc` or `~/.zshrc`):

```bash
alias awslocal='aws --endpoint-url=http://localhost:4566'
awslocal s3 ls        # lists buckets in the simulator (empty at first)
```

## 4. Your first Terraform project

This folder is a minimal Terraform project:

- `provider.tf` — uses the AWS provider, but redirects all service endpoints to
  LocalStack on `http://localhost:4566` with dummy credentials.
- `main.tf` — creates one S3 bucket.
- `outputs.tf` — prints the bucket name after `apply`.

Run it:

```bash
terraform init      # download the AWS provider (once per project)
terraform plan      # show what Terraform would create — changes nothing
terraform apply     # create it (confirm with "yes")
```

Verify with the AWS CLI:

```bash
awslocal s3 ls
awslocal s3api list-buckets
```

## 5. Clean up

```bash
terraform destroy   # removes the bucket again
docker compose down # stops the simulator
```

## The Terraform workflow (remember this)

```
terraform init → plan → apply → ... → destroy
```

- `init` — prepare the working directory (download providers and modules)
- `plan` — preview the changes; never changes anything
- `apply` — create/update resources to match your code
- `destroy` — delete everything Terraform created

## Troubleshooting

- `terraform: command not found` → Terraform is not in your `PATH`; reinstall or fix `PATH`.
- `Cannot connect to the Docker daemon` → start Docker Desktop.
- `connection refused` on port 4566 → LocalStack is not running; run `docker compose up -d`.
- `awslocal: command not found` → the alias only exists in the shell where you defined it.
