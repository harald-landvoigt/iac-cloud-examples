output "vpc_id" {
  description = "ID of the created VPC"
  value       = aws_vpc.this.id
}

output "subnet_ids" {
  description = "IDs of the two public subnets"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "IDs of the two private subnets (used by EKS Fargate and Aurora)"
  value       = aws_subnet.private[*].id
}

output "ecr_repository_name" {
  description = "Name of the ECR repository (Docker image repo)"
  value       = aws_ecr_repository.app.name
}

output "ecr_repository_url" {
  description = "URL to push Docker images to, e.g. docker push <url>:latest"
  value       = aws_ecr_repository.app.repository_url
}

output "eks_cluster_name" {
  description = "Name of the EKS cluster"
  value       = aws_eks_cluster.this.name
}

output "eks_cluster_endpoint" {
  description = "Kubernetes API endpoint of the cluster"
  value       = aws_eks_cluster.this.endpoint
}

output "fargate_profile_name" {
  description = "Name of the Fargate profile (pods in namespace 'webservice' run on Fargate)"
  value       = aws_eks_fargate_profile.default.fargate_profile_name
}

output "db_cluster_identifier" {
  description = "Identifier of the Aurora PostgreSQL cluster"
  value       = aws_rds_cluster.this.cluster_identifier
}

output "db_cluster_endpoint" {
  description = "Writer endpoint of the database (connection string host)"
  value       = aws_rds_cluster.this.endpoint
}

output "db_port" {
  value = aws_rds_cluster.this.port
}

output "api_id" {
  description = "ID of the API Gateway HTTP API"
  value       = aws_apigatewayv2_api.this.id
}

output "api_invoke_url" {
  description = "Base URL of the deployed API stage (data plane — not emulated locally)"
  value       = aws_apigatewayv2_stage.default.invoke_url
}
