variable "project"{} variable "cidr"{}
data "aws_availability_zones" "azs" { state = "available" }
resource "aws_vpc" "this" { cidr_block = var.cidr enable_dns_hostnames = true tags = {Name="${var.project}-vpc"} }
resource "aws_internet_gateway" "igw" { vpc_id = aws_vpc.this.id tags = {Name="${var.project}-igw"} }
resource "aws_subnet" "public" { count=2 vpc_id=aws_vpc.this.id cidr_block=cidrsubnet(var.cidr,8,count.index) availability_zone=data.aws_availability_zones.azs.names[count.index] map_public_ip_on_launch=true tags={Name="${var.project}-public-${count.index}", Tier="public"} }
resource "aws_subnet" "private" { count=2 vpc_id=aws_vpc.this.id cidr_block=cidrsubnet(var.cidr,8,count.index+10) availability_zone=data.aws_availability_zones.azs.names[count.index] tags={Name="${var.project}-private-${count.index}", Tier="private"} }
resource "aws_eip" "nat" { domain="vpc" }
resource "aws_nat_gateway" "nat" { allocation_id=aws_eip.nat.id subnet_id=aws_subnet.public[0].id }
resource "aws_route_table" "public" { vpc_id=aws_vpc.this.id route { cidr_block="0.0.0.0/0" gateway_id=aws_internet_gateway.igw.id } }
resource "aws_route_table" "private" { vpc_id=aws_vpc.this.id route { cidr_block="0.0.0.0/0" nat_gateway_id=aws_nat_gateway.nat.id } }
resource "aws_route_table_association" "pub" { count=2 subnet_id=aws_subnet.public[count.index].id route_table_id=aws_route_table.public.id }
resource "aws_route_table_association" "priv" { count=2 subnet_id=aws_subnet.private[count.index].id route_table_id=aws_route_table.private.id }
output "vpc_id" { value=aws_vpc.this.id } output "public_subnet_ids" { value=aws_subnet.public[*].id } output "private_subnet_ids" { value=aws_subnet.private[*].id }
