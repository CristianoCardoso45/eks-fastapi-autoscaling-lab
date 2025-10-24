variable "ecr_repository_name" {
  description = "Nome do repositório ECR para armazenar a imagem da FastAPI"
  type        = string
  default     = "fastapi-autoscaling"
}
