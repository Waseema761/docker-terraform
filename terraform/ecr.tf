# Create ECR Repository
resource "aws_ecr_repository" "app" {
  name = var.project_name

  image_scanning_configuration {
    scan_on_push = true
  }

  tags = {
    Name = "cloud-microservice-ecr"
  }
}

# Push Docker image to ECR using Terraform (workaround)
resource "null_resource" "docker_push" {

  provisioner "local-exec" {
    command = <<EOF
aws ecr get-login-password --region ${var.aws_region} \
| docker login --username AWS --password-stdin ${aws_ecr_repository.app.repository_url}

docker build -t ${var.project_name} ../docker
docker tag ${var.project_name}:latest ${aws_ecr_repository.app.repository_url}:latest
docker push ${aws_ecr_repository.app.repository_url}:latest
EOF
  }

  depends_on = [aws_ecr_repository.app]
}
