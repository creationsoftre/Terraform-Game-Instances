module "create_vpc" {
  source = "../../../modules/vpc"

  vpc_cidr_block       = "10.0.0.0/16"
  instance_tenancy     = "default"
  enable_dns_support   = "true"
  enable_dns_hostnames = "true"
  vpc_tag_name         = "terrortown_vpc"

  subnet_cidr_block = "10.0.1.0/24"
  subnet_tag_name   = "terrortown_inst_subnet"

  availability_zone = "us-east-1b"

  internet_gateway_tag_name = "terrortown-igw"
  route_table_tag_name      = "terrortown-rt"
  rt_route                  = "0.0.0.0/0"
}