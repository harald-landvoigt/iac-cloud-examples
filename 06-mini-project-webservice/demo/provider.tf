terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Redirect the AWS provider to the local AWS Emulator (see folder 02:
# docker compose up + source emulator-env.sh).
# The endpoints block lists the services this project uses — extend it
# if you add more resources.
provider "aws" {
  region                      = "us-east-1"
  access_key                  = "test"
  secret_key                  = "test"
  skip_credentials_validation = true
  skip_requesting_account_id  = true
  skip_metadata_api_check     = true
  skip_region_validation      = true

  # The emulator serves HTTPS with its own self-signed certificate.
  insecure = true

  endpoints {
    ec2          = "https://127.0.0.1:9297"
    iam          = "https://127.0.0.1:9297"
    sts          = "https://127.0.0.1:9297"
    eks          = "https://127.0.0.1:9297"
    ecr          = "https://127.0.0.1:9297"
    rds          = "https://127.0.0.1:9297"
    apigatewayv2 = "https://127.0.0.1:9297"
  }
}
