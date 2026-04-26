variable "project"{} resource "aws_iam_user" "ci" { name="${var.project}-ci-user" } output "ci_user" { value=aws_iam_user.ci.name }
