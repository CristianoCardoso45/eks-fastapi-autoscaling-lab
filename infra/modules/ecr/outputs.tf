output "repository_url" {
  description = "URL do repositório ECR criado"
  value       = aws_ecr_repository.fastapi_repo.repository_url
}
