
# Variáveis gerais da AWS  #
variable "aws_region" {
  description = "Região da AWS onde os recursos serão criados"
  type        = string
  default     = "us-east-2"
}

# Configurações da VPC     #
variable "vpc_cidr" {
  description = "Bloco CIDR da VPC principal"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_count" {
  description = "Número de subnets públicas"
  type        = number
  default     = 2
}

# Configurações do EKS     #
variable "cluster_name" {
  description = "Nome do cluster EKS"
  type        = string
  default     = "eks-fastapi-lab"
}

variable "node_group_name" {
  description = "Nome do grupo de nodes do EKS"
  type        = string
  default     = "eks-nodes"
}


variable "instance_type" {
  description = "Tipo de instância EC2 usada nos nodes do EKS"
  type        = string
  default     = "t3.small"
}

variable "desired_capacity" {
  description = "Número desejado de nodes no cluster"
  type        = number
  default     = 2
}

variable "min_capacity" {
  description = "Número mínimo de nodes no cluster"
  type        = number
  default     = 2
}

variable "max_capacity" {
  description = "Número máximo de nodes no cluster (para autoscaling)"
  type        = number
  default     = 10
}

# Configurações do ECR     #
variable "ecr_repository_name" {
  description = "Nome do repositório ECR para armazenar a imagem da API FastAPI"
  type        = string
  default     = "fastapi-autoscaling"
}
