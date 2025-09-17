# Create Private key for ec2 Instance
resource "tls_private_key" "private_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Create Key pair for ec2 Instance
resource "aws_key_pair" "generated_key" {
  key_name   = var.key_pair_name
  public_key = tls_private_key.private_key.public_key_openssh
}

# Create .pem file for ec2 Instance
resource "local_sensitive_file" "pem_file" {
  filename = pathexpand("./${aws_key_pair.generated_key.key_name}.pem")
  file_permission = var.file_permission
  directory_permission = var.directory_permission
  content = tls_private_key.private_key.private_key_pem
}


# Create ec2 instance
resource "aws_instance" "ec2_instance" {
  ami           = var.ec2_ami
  instance_type = var.ec2_instance_type
  subnet_id     = var.subnet_id
  key_name      = aws_key_pair.generated_key.key_name

  root_block_device {
    encrypted = var.encrypted
    volume_size = var.volume_size
    volume_type = var.volume_type
  }

  tags = {
    Name = var.ec2_instance_name
  }

  volume_tags   = {
    Name = var.ec2_volume_tag_name
  }
}