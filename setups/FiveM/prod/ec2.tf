module "create_ec2" {
  source = "../../../modules/ec2"

  ec2_instance_name    = "terrortown_instance"
  ec2_ami              = "ami-0d86c69530d0a048e"
  ec2_instance_type    = "t2.medium"
  ec2_volume_tag_name  = "terrortown_volume"
  key_pair_name        = "terrortown_instance_key_prod"
  subnet_id            = module.create_vpc.subnet_id
  file_permission      = "600"
  directory_permission = "700"
  encrypted            = false
  volume_size          = 250
  volume_type          = "gp3"
}