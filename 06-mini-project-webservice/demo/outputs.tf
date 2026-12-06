output "ecr_repository_url" {
  description = "Push your Docker image here (real AWS flow)"
  value       = module.webservice.ecr_repository_url
}

output "eks_cluster_name" {
  value = module.webservice.eks_cluster_name
}

output "db_cluster_endpoint" {
  description = "Database host for the application"
  value       = module.webservice.db_cluster_endpoint
}

output "api_invoke_url" {
  description = "Public URL of the API (data plane — works against real AWS only)"
  value       = module.webservice.api_invoke_url
}
