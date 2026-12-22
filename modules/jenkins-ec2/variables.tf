
variable "project_name" {
  description = "Project name"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "key_name" {
  description = "Existing EC2 key pair"
  type        = string
  default     = ""
}

variable "my_ip" {
  description = "Public IP allowed to access Jenkins and SSH"
  type        = string
}


variable "ecr_repository_arn" {
  description = "ARN of the ECR repository Jenkins can access"
  type        = string
}