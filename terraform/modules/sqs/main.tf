variable "project"{} resource "aws_sqs_queue" "q" { name="${var.project}-delivery-events" } output "queue_url" { value=aws_sqs_queue.q.url }
