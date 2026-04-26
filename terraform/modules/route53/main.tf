variable "project"{} variable "domain_name"{} variable "alb_dns_name"{} variable "alb_zone_id"{}
resource "aws_route53_zone" "zone" { name=var.domain_name }
resource "aws_route53_record" "api" { zone_id=aws_route53_zone.zone.zone_id name="api.${var.domain_name}" type="A" alias { name=var.alb_dns_name zone_id=var.alb_zone_id evaluate_target_health=true } }
