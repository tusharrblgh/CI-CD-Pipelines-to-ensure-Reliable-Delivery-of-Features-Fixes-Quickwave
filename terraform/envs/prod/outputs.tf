output "ecr_repository_url" { value = module.ecr.repository_url }
output "eks_cluster_name" { value = module.eks.cluster_name }
output "alb_dns_name" { value = module.alb.alb_dns_name }
output "api_gateway_url" { value = module.apigateway.invoke_url }
