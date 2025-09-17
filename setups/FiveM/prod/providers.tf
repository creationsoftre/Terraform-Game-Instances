terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.1.0"
    }
  }
}

provider "aws" {
  shared_credentials_files = ["~/.aws/credentials"]
  region                   = "us-east-1"
  profile                  = "production"

  default_tags {
    tags = {
      Application = "FIVEM"
      Environment = "prod"
      Terraform   = "True"
    }
  }
}