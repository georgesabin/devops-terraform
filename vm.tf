data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = [var.filter_ubuntu.value]
  }

  owners = [var.filter_ubuntu.owner]
}

resource "aws_key_pair" "main" {
  key_name   = "deployer-key"
  public_key = var.ssh_public_key
}

resource "aws_instance" "main" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.main.id]
  key_name               = aws_key_pair.main.key_name

  tags = {
    Name = "ubuntu-26-t3-micro"
  }
}