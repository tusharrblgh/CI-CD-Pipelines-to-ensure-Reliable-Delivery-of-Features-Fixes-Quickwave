provider "aws" { region = var.aws_region }
module "vpc" { source = "../../modules/vpc" project = var.project cidr = "10.20.0.0/16" }
module "iam" { source = "../../modules/iam" project = var.project }
module "ecr" { source = "../../modules/ecr" project = var.project }
module "s3" { source = "../../modules/s3" project = var.project }
module "rds" { source = "../../modules/rds" project = var.project vpc_id = module.vpc.vpc_id subnet_ids = module.vpc.private_subnet_ids db_password = var.db_password }
module "eks" { source = "../../modules/eks" project = var.project subnet_ids = module.vpc.private_subnet_ids }
module "ecs" { source = "../../modules/ecs" project = var.project vpc_id = module.vpc.vpc_id subnet_ids = module.vpc.private_subnet_ids image = module.ecr.repository_url }
module "alb" { source = "../../modules/alb" project = var.project vpc_id = module.vpc.vpc_id subnet_ids = module.vpc.public_subnet_ids }
module "sqs" { source = "../../modules/sqs" project = var.project }
module "sns" { source = "../../modules/sns" project = var.project }
module "lambda" { source = "../../modules/lambda" project = var.project sns_topic_arn = module.sns.topic_arn }
module "apigateway" { source = "../../modules/apigateway" project = var.project lambda_arn = module.lambda.lambda_arn lambda_name = module.lambda.lambda_name }
module "codeartifact" { source = "../../modules/codeartifact" project = var.project }
module "cloudfront" { source = "../../modules/cloudfront" project = var.project bucket_domain = module.s3.bucket_domain }
module "cloudwatch" { source = "../../modules/cloudwatch" project = var.project alb_arn_suffix = module.alb.alb_arn_suffix }
module "route53" { source = "../../modules/route53" project = var.project domain_name = var.domain_name alb_dns_name = module.alb.alb_dns_name alb_zone_id = module.alb.alb_zone_id }
