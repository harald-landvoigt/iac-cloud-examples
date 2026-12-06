# Demo usage of the reusable webservice module:
# one module block creates the whole stack (VPC, ECR, EKS Fargate,
# Aurora PostgreSQL, API Gateway).
module "webservice" {
  source = "../modules/webservice"

  name_prefix = "htl-shop"

  # sensitive input — prompted by Terraform (or via a gitignored terraform.tfvars)
  db_master_password = var.db_master_password

  tags = {
    Environment = "local-emulator"
    ManagedBy   = "terraform"
  }
}
