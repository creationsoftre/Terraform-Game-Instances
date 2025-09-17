
#Terraform Version 1.2.2 is required
terraform {
  required_version = ">= 1.2.2"
}

# Creates VPC, IPv4 CIDR, DNS Support & Name, and Tags
resource "aws_vpc" "vpc" {
  cidr_block           = var.vpc_cidr_block
  instance_tenancy     = var.instance_tenancy
  enable_dns_support   = var.enable_dns_support
  enable_dns_hostnames = var.enable_dns_hostnames
  tags = {
    Name = var.vpc_tag_name
  }
}

# Creating Public Subnet in VPC
resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.subnet_cidr_block
  map_public_ip_on_launch = "true"
  availability_zone       = var.availability_zone
  tags = {
    Name = var.subnet_tag_name
  }
}

# Creating Internet Gateway in AWS VPC
resource "aws_internet_gateway" "server_igw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = var.internet_gateway_tag_name
  }
}

# Creating Route Tables for Internet Gateway
resource "aws_route_table" "route_table" {
  vpc_id = aws_vpc.vpc.id
  route {
    cidr_block = var.rt_route
    gateway_id = aws_internet_gateway.server_igw.id
  }

  tags = {
    Name = var.route_table_tag_name
  }
}

# Creating Route Associations public subnet
resource "aws_route_table_association" "rt_association" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.route_table.id
}

