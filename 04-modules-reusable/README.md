# 04 — Modules: reusable building blocks

Hardcoding resources works for demos, but real projects repeat the same patterns
(a bucket with versioning, a queue with tags, ...). A **module** is a folder with
Terraform files that you reuse from any project with a `module` block:

```hcl
module "logs" {
  source      = "../modules/s3_bucket"
  bucket_name = "htl-demo-logs"
}
```

- `source` — where the module lives (a local path here; can also be git or the Terraform Registry)
- the other arguments — **inputs** (the module's `variable` blocks)
- the results — **outputs** (the module's `output` blocks), read as `module.logs.bucket_name`

## Layout

```
04-modules-reusable/
├── modules/
│   ├── s3_bucket/          # reusable S3 bucket module
│   │   ├── variables.tf    #   inputs
│   │   ├── main.tf         #   resources
│   │   └── outputs.tf      #   outputs
│   └── sqs_queue/          # reusable SQS queue module
│       ├── variables.tf
│       ├── main.tf
│       └── outputs.tf
└── example/                # a root project that USES both modules
    ├── provider.tf         # AWS Emulator provider config (as in folder 02)
    ├── main.tf
    └── outputs.tf
```

## Run the example

```bash
cd 04-modules-reusable/example
terraform init       # also "installs" the local modules — run init again after changing them
terraform apply

aws s3 ls            # after: source ../../02-basic-setup-terraform/emulator-env.sh
aws sqs list-queues
```

The example creates **two buckets from the same module** (one with versioning
enabled, one without) and **one queue** — identical module code, different inputs.

## Module best practices

- One module per concern ("a bucket", "a queue"), not one module per project.
- Never hardcode values inside a module — use `variable` blocks with a `description`
  and a sensible `default` where possible.
- Expose what callers need via `output` blocks (names, ARNs, URLs).
- For remote modules (Registry, git) always pin a `version`.
- Run `terraform init` again after adding or changing a module.
