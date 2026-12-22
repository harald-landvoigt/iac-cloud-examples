variable "name_prefix" {
  description = "Prefix for all resource names (project name)"
  type        = string
  default     = "htl-demo"
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC created for the webservice"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Two availability zones for the subnets (EKS/RDS need at least two)"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "db_master_username" {
  description = "Master username of the Aurora PostgreSQL cluster"
  type        = string
  default     = "postgres"
}

variable "db_master_password" {
  description = "Master password of the Aurora PostgreSQL cluster — pass via prompt or a gitignored terraform.tfvars, never commit it"
  type        = string
  sensitive   = true
}

variable "db_serverless_min_capacity" {
  description = "Minimum capacity of Aurora Serverless v2 in ACUs (0.5 = smallest)"
  type        = number
  default     = 0.5
}

variable "db_serverless_max_capacity" {
  description = "Maximum capacity of Aurora Serverless v2 in ACUs"
  type        = number
  default     = 2
}

variable "backend_url" {
  description = "Upstream URL for the API Gateway HTTP_PROXY demo integration (in real AWS, replace with a VPC Link / NLB target for EKS)"
  type        = string
  default     = "https://example.com"
}

variable "tags" {
  description = "Tags applied to all resources"
  type        = map(string)
  default     = {}
}
