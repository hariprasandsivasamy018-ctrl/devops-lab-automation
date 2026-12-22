

\# DevOps Lab Automation



Reusable Terraform project to provision Jenkins EC2 and Amazon ECR.



\## Prerequisites

\- Terraform

\- AWS CLI

\- Active AWS lab credentials

\- Existing EC2 key pair (optional)



\## Configure

Copy the example variables file:



```powershell

Copy-Item terraform.tfvars.example terraform.tfvars

```



Update terraform.tfvars with your public IP and required settings.



\## Deploy



```bash

terraform init

terraform validate

terraform plan

terraform apply

```



\## Destroy lab resources



```bash

terraform destroy

```



\## Resources

\- Jenkins EC2

\- Security Group

\- IAM Role and Instance Profile

\- ECR Repository



\## Security

Never commit terraform.tfvars, Terraform state files, AWS credentials, or private keys.



