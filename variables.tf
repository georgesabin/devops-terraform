variable "aws_region" {
  type    = string
  default = "eu-central-1"
}

variable "aws_ec2_endpoint" {
  type    = string
  default = "http://localhost:4566"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "my_ip" {
  type    = string
  default = "0.0.0.0/0"
}

variable "ssh_public_key" {
  type    = string
  default = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFvzbRgYxx7ql+3dSNEW4/qGspY2LAsYKA2O9CCST0Kq sabin@sabin-XPS-15-9510"
}

variable "filter_ubuntu" {
  type = object({
    value = string
    owner = string
  })
  default = {
    value = "ubuntu/images/hvm-ssd/ubuntu-xenial-16.04-amd64-server-*"
    owner = "099720109477"
  }
}