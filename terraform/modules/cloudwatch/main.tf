variable "project"{} variable "alb_arn_suffix"{}
resource "aws_cloudwatch_metric_alarm" "alb_5xx" { alarm_name="${var.project}-alb-5xx" comparison_operator="GreaterThanThreshold" evaluation_periods=2 metric_name="HTTPCode_ELB_5XX_Count" namespace="AWS/ApplicationELB" period=60 statistic="Sum" threshold=5 dimensions={LoadBalancer=var.alb_arn_suffix} }
