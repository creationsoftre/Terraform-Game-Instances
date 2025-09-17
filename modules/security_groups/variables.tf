variable "vpc_id" {
  type = string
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

variable "server_egress_rules" {
  default = [
    {
      port = 0
      proto = 0
      cidr_blocks = ["0.0.0.0/0"]
      description = "All Traffic"
    },
  ]
}

variable "security_group_tags" {
  default = null
  type = string
}

variable "primary_network_interface_id" {
  default = null
  type = string
}

