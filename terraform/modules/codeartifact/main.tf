variable "project"{}
resource "aws_codeartifact_domain" "d" { domain=var.project }
resource "aws_codeartifact_repository" "maven" { repository="maven-releases" domain=aws_codeartifact_domain.d.domain }
