terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}


# EC2 Instance
resource "aws_instance" "demo_ec2" {
  ami                    = "ami-0ff5003538b60d5ec"   # Amazon Linux 2 (ap-south-1)
  instance_type           = "t2.micro"
  
  tags = {
    Name        = "terraform-ec2-demo"
  
  }
}
