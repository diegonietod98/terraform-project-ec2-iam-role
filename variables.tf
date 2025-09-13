variable "aws_region" {
  default = "us-east-1"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  default = "10.0.1.0/24"
}

variable "instance_type" {
  default = "t2.micro" # Free Tier
}

variable "ami_id" {
  description = "AMI Ubuntu LTS 22.04 en us-east-1"
  default     = "ami-080e1f13689e07408"
}
