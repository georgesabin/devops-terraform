resource "aws_key_pair" "main" {
  key_name = "deployer-key"
  public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFvzbRgYxx7ql+3dSNEW4/qGspY2LAsYKA2O9CCST0Kq sabin@sabin-XPS-15-9510"
}

resource "aws_instance" "main" {
  ami = "ami-09210fce700e4843a"
  instance_type = "t3.micro"
  subnet_id = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.main.id]
  key_name = aws_key_pair.main.key_name

  tags = {
    Name = "ubuntu-26-t3-micro"
  }
}