module "jenkins" {
  source = "./modules/jenkins-ec2"

  project_name       = var.project_name
  instance_type      = var.instance_type
  key_name           = var.key_name
  my_ip              = var.my_ip
  ecr_repository_arn = aws_ecr_repository.app.arn
}