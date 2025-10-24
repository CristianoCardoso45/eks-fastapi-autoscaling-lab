############################
# Variáveis do módulo EKS  #
############################

variable "vpc_id" {
  description = "ID da VPC onde o cluster será criado"
  type        = string
}

variable "subnets" {
  description = "Lista de subnets públicas para o cluster"
  type        = list(string)
}

variable "cluster_name" {
  description = "Nome do cluster EKS"
  type        = string
}

variable "node_group_name" {
  description = "Nome do grupo de nodes"
  type        = string
}

variable "instance_type" {
  description = "Tipo de instância EC2 dos nodes"
  type        = string
  default     = "t4g.small"
}

variable "desired_capacity" {
  description = "Quantidade desejada de nodes no cluster"
  type        = number
  default     = 2
}

variable "min_capacity" {
  description = "Quantidade mínima de nodes"
  type        = number
  default     = 2
}

variable "max_capacity" {
  description = "Quantidade máxima de nodes (autoscaling)"
  type        = number
  default     = 10
}

