
variable "aws_region" {
  description = "AWS region for the DevOps lab"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name used for AWS resources"
  type        = string
  default     = "devops-lab"
}

variable "instance_type" {
  description = "Jenkins EC2 instance type"
  type        = string
  default     = "t3.medium"
}

variable "key_name" {
  description = "Existing EC2 key pair name"
  type        = string
  default     = ""
}

variable "my_ip" {
  description = "Your public IP address with /32 for SSH and Jenkins access"
  type        = string
}
