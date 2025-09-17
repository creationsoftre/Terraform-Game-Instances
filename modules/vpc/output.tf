output "vpc_id" {
    value = aws_vpc.vpc.id
    description = "The ID for the VPC"
}

output "subnet_id" {
  value = aws_subnet.public_subnet.id
}