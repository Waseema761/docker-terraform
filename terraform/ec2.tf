resource "aws_instance" "app" {
  ami           = "ami-0c83cb1c664994bbd"
  instance_type = var.instance_type

  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  key_name               = "ansible"

  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name

  user_data = templatefile("${path.module}/userdata.sh", {
    AWS_REGION = var.aws_region
    ECR_URL    = aws_ecr_repository.app.repository_url
  })

  depends_on = [null_resource.docker_push]
}
