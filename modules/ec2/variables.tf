variable "ec2_ami" {
  type        = string
  description = "AMI to use on the webserver instance"
}


variable "ec2_instance_type" {
  type        = string
  description = "EC2 Instance type."
  default     = ""
}

variable "ec2_instance_name" {
  type        = string
  description = "The name of the EC2 Instance"
}

variable "ec2_volume_tag_name" {
  type        = string
  description = "The name of the EC2 Instance Volume Tags"
}

variable "key_pair_name" {
  type        = string
  description = "key pair name for ec2 instance"
}

variable "encrypted" { 
    type = bool
    description = "Whether to enable volume encryption"
}

variable "volume_size"{
  type = string
  description = "Size of the volume in gibibytes (GiB)"
}

variable "volume_type" {
  type = string
  description = "Type of volume."
}


variable "subnet_id" {
  type        = string
}

variable "file_permission" {
  type = string
}

variable "directory_permission" {
  type = string
}



