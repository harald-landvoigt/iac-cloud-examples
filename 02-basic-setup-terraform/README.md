# 02 — Basic setup: Terraform + AWS Emulator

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

> On Linux you can also install the emulator directly as an RPM/Debian package
> (no Docker needed): https://docs.aws.amazon.com/emulator/latest/userguide/getting-started-linux.html
> This folder uses the Docker path, which works the same on Windows, macOS and Linux.

## 2. Start the AWS Emulator

The [AWS Emulator](https://docs.aws.amazon.com/emulator/) is AWS's official local
emulator of the AWS APIs. It serves all services on **one HTTPS endpoint,
`https://127.0.0.1:9297`** — no AWS account, no costs. AWS publishes no prebuilt
Docker image, so `docker compose` builds it from the `Dockerfile` in this folder
(the official recipe from the AWS docs).

```bash
cd 02-basic-setup-terraform
docker compose up --build -d    # first run builds the image, then starts the emulator
docker compose ps
```

Wait until the emulator is ready (it writes its certificate to
`~/.aws/emulator/9297/ca.pem` on startup):

```bash
for i in $(seq 30); do
  curl -sf --cacert ~/.aws/emulator/9297/ca.pem https://127.0.0.1:9297/__admin/health && break
  sleep 1
done
# expected output: ok
```

> The compose file starts the emulator with `--auth off`, so dummy credentials are
> accepted — safe here because the port is published on `127.0.0.1` only.
> See https://docs.aws.amazon.com/emulator/latest/userguide/security.html
> To stop: `docker compose down`. Emulated resources live in memory and are lost
> when the emulator stops — restart for a clean state.

## 3. Point your shell at the emulator

```bash
source emulator-env.sh     # sets AWS_ENDPOINT_URL, AWS_CA_BUNDLE, dummy creds, region
```

Check that you really reach the emulator and not AWS:

```bash
aws sts get-caller-identity
# -> "Account": "000000000000"  (the emulator's fixed account; a real AWS account
#    would show your own 12-digit account ID)
```

Now plain `aws ...` commands talk to the emulator:

```bash
aws s3 ls        # empty at first
```

## 4. Your first Terraform project

This folder is a minimal Terraform project:

- `provider.tf` — uses the AWS provider, but redirects all service endpoints to the
  emulator on `https://127.0.0.1:9297` (`insecure = true` because the emulator uses
  its own certificate; dummy credentials because of `--auth off`).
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
aws s3 ls
aws s3api list-buckets
```

## 5. Clean up

```bash
terraform destroy   # removes the bucket again
docker compose down # stops the emulator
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

- `Cannot connect to the Docker daemon` → start Docker Desktop.
- `curl: (60) SSL certificate problem` / ca.pem missing → the emulator is still
  starting; run the wait loop above. After a crash, restart with
  `docker compose down && docker compose up --build -d`.
- `connection refused` on port 9297 → emulator not running: `docker compose ps`.
- A service answers with `NotImplemented` (HTTP 501) → that operation is not
  emulated yet; check the per-service fidelity scores:
  https://github.com/aws/aws-emulator/releases
- `terraform: command not found` → Terraform is not in your `PATH`; reinstall or fix `PATH`.
