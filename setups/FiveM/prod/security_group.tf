module "create_security_groups" {
  source = "../../../modules/security_groups"

  vpc_id = module.create_vpc.vpc_id

  server_ingress_rules = [
    {
      port        = 22
      proto       = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Required port to SSH into Instance, can be changed based on OS."
    },
    {
      port        = 3389
      proto       = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Required port to RDP into Instance, can be changed based on OS."
    },
    {
      port        = 30120
      proto       = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Required port for FiveM Server. Protocol: TCP, can be changed."
    },
    {
      port        = 30120
      proto       = "udp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Required port for FiveM Server. Protocol: UDP, can be changed."
    },
    {
      port        = 3306
      proto       = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Required port for MYSQL. Protocol: TCP, can be changed."
    },

    {
      port        = 443
      proto       = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Required port for HTTPS. Protocol: TCP, can be changed."
    },

    {
      port        = 80
      proto       = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Required port for HTTP. Protocol: TCP, can be changed."
    },

    {
      port        = 40120
      proto       = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Required port for TXAdmin. Protocol: TCP, can be changed."
    },


    {
      port        = 40120
      proto       = "udp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Required port for TXAdmin. Protocol: UDP, can be changed."
    },

  ]

  server_egress_rules = [
     {
      port        = 30120
      proto       = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Required port for FiveM Server. Protocol: TCP, can be changed."
    },
    {
      port        = 30120
      proto       = "udp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Required port for FiveM Server. Protocol: UDP, can be changed."
    },
    {
      port        = 3306
      proto       = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Required port for MYSQL. Protocol: TCP, can be changed."
    },

    {
      port        = 443
      proto       = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Required port for HTTPS. Protocol: TCP, can be changed."
    },

    {
      port        = 80
      proto       = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Required port for HTTP. Protocol: TCP, can be changed."
    },

    {
      port        = 40120
      proto       = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Required port for TXAdmin. Protocol: TCP, can be changed."
    },


    {
      port        = 40120
      proto       = "udp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Required port for TXAdmin. Protocol: UDP, can be changed."
    },
  ]

  security_group_tags          = ""
  primary_network_interface_id = module.create_ec2.primary_network_interface_id
}