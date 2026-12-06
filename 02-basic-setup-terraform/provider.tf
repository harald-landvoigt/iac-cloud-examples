terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# The AWS provider normally talks to the real AWS cloud.
# Here we redirect every service endpoint to the local AWS Emulator
# (https://127.0.0.1:9297, started via `docker compose up` in this folder).
provider "aws" {
  region                      = "us-east-1"
  access_key                  = "test"
  secret_key                  = "test"
  skip_credentials_validation = true
  skip_requesting_account_id  = true
  skip_metadata_api_check     = true
  skip_region_validation      = true

  # The emulator serves HTTPS with its own self-signed certificate.
  # OK for a local test endpoint — never use insecure against real AWS.
  insecure = true

  # With an IP address in the endpoint, S3 requests use path-style URLs,
  # which is what the emulator expects.
  s3_use_path_style = true

  endpoints {
    sts      = "https://127.0.0.1:9297"
    iam      = "https://127.0.0.1:9297"
    s3       = "https://127.0.0.1:9297"
    sqs      = "https://127.0.0.1:9297"
    sns      = "https://127.0.0.1:9297"
    dynamodb = "https://127.0.0.1:9297"
  }
}
