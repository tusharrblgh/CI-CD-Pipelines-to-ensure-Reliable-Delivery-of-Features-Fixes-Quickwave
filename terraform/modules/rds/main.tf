variable "project"{} variable "vpc_id"{} variable "subnet_ids"{type=list(string)} variable "db_password"{sensitive=true}
resource "aws_db_subnet_group" "db" { name="${var.project}-db-subnets" subnet_ids=var.subnet_ids }
resource "aws_security_group" "db" { name="${var.project}-rds-sg" vpc_id=var.vpc_id ingress { from_port=5432 to_port=5432 protocol="tcp" cidr_blocks=["10.20.0.0/16"] } egress { from_port=0 to_port=0 protocol="-1" cidr_blocks=["0.0.0.0/0"] } }
resource "aws_db_instance" "pg" { identifier="${var.project}-postgres" engine="postgres" engine_version="16" instance_class="db.t3.micro" allocated_storage=20 db_name="quickwave" username="quickwave" password=var.db_password multi_az=true skip_final_snapshot=true db_subnet_group_name=aws_db_subnet_group.db.name vpc_security_group_ids=[aws_security_group.db.id] }
output "endpoint" { value=aws_db_instance.pg.endpoint }
