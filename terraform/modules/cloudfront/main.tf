variable "project"{} variable "bucket_domain"{}
resource "aws_cloudfront_distribution" "cdn" {
 enabled=true
 origin { domain_name=var.bucket_domain origin_id="s3" }
 default_cache_behavior { target_origin_id="s3" viewer_protocol_policy="redirect-to-https" allowed_methods=["GET","HEAD"] cached_methods=["GET","HEAD"] forwarded_values { query_string=false cookies { forward="none" } } }
 restrictions { geo_restriction { restriction_type="none" } }
 viewer_certificate { cloudfront_default_certificate=true }
}
output "domain_name" { value=aws_cloudfront_distribution.cdn.domain_name }
