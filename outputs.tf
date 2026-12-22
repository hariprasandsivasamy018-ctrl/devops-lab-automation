output "jenkins_instance_id" {
  value = module.jenkins.instance_id
}

output "jenkins_public_ip" {
  value = module.jenkins.public_ip
}

output "jenkins_url" {
  value = module.jenkins.jenkins_url
}

output "ecr_repository_url" {
  value = aws_ecr_repository.app.repository_url
}