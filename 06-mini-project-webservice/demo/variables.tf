variable "db_master_password" {
  description = "Master password for the Aurora PostgreSQL cluster. Terraform prompts for it on apply — or put it in a terraform.tfvars file (gitignored). Never commit real passwords."
  type        = string
  sensitive   = true
}
