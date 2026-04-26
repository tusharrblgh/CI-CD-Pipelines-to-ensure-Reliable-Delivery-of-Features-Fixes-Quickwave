variable "project"{} variable "lambda_arn"{} variable "lambda_name"{}
resource "aws_apigatewayv2_api" "api" { name="${var.project}-api-gw" protocol_type="HTTP" }
resource "aws_apigatewayv2_stage" "stage" { api_id=aws_apigatewayv2_api.api.id name="$default" auto_deploy=true }
output "invoke_url" { value=aws_apigatewayv2_stage.stage.invoke_url }
