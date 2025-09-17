variable "vpc_cidr_block" {
  type        = string
  description = "Subnet cider block"
}

variable "instance_tenancy" {
  type        = string
  description = " A tenancy option for instances launched into the VPC."
}
variable "enable_dns_support" {
  type        = string
  description = "A boolean flag to enable/disable DNS support in the VPC."
}
variable "enable_dns_hostnames" {
  type        = string
  description = "A boolean flag to enable/disable DNS hostnames in the VPC."
}

variable "vpc_tag_name" {
  type        = string
  description = "name for vpc tag"
}

variable "subnet_cidr_block" {
  type        = string
  description = "public subnet cider block"
}

variable "subnet_tag_name" {
  type        = string
  description = "name for public subnet tag"
}

variable "rt_route" {
  type        = string
  default     = "0.0.0.0/0"
  description = "Route Table Route. Default value is 0.0.0.0/0"
}

variable "route_table_tag_name" {
  type        = string
  description = "name for route table tag"
}

variable "internet_gateway_tag_name" {
  type        = string
  description = "name for internet gateway tag"
}

variable "server_ingress_rules" {
  default = [
    {
      port = 22
      proto = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "SSH Access for web server"
    },
    {
      port = 3389
      proto = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "RDP Access for web server"
    },
  ]
}


variable "availability_zone" {
  type        = string
  description = "public availability zone"
}

