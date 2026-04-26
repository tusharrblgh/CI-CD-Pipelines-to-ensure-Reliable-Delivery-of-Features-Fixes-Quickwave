variable "project"{} resource "aws_sns_topic" "topic" { name="${var.project}-release-alerts" } output "topic_arn" { value=aws_sns_topic.topic.arn }
