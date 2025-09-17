# Security Group for HTTP
resource "aws_security_group" "server_security_group" {
  name = "server_security_group"
  description = "A security group that allows inbound traffic for The Server."
  vpc_id = var.vpc_id

  dynamic "ingress" {
    for_each = var.server_ingress_rules
    content {
      from_port = ingress.value.port
      to_port = ingress.value.port
      protocol = ingress.value.proto
      cidr_blocks = ingress.value.cidr_blocks
      description = ingress.value.description
    }
  }

  dynamic "egress" {
    for_each = var.server_egress_rules
    content {
      from_port = egress.value.port
      to_port = egress.value.port
      protocol = egress.value.proto
      cidr_blocks = egress.value.cidr_blocks
      description = egress.value.description
    }
  }

  tags = {
    Name = var.security_group_tags
  }
}


# Security Security Group attachment for public instance
resource "aws_network_interface_sg_attachment" "server_sg_attachment" {
  security_group_id    = aws_security_group.server_security_group.id
  network_interface_id = var.primary_network_interface_id
}