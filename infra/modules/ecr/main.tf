
resource "aws_ecr_repository" "fastapi_repo" {
  name                 = var.ecr_repository_name
  image_tag_mutability = "MUTABLE"

  tags = {
    Name = var.ecr_repository_name
    Env  = "lab"
  }
}
