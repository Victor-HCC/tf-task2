data "aws_vpc" "main" {
  filter {
    name   = "tag:Name"
    values = ["cmtr-a7qm9ixv-vpc"]
  }
}

data "aws_subnets" "public" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.main.id]
  }

  filter {
    name   = "map-public-ip-on-launch"
    values = ["true"]
  }
}

data "aws_security_group" "ssh" {
  filter {
    name   = "group-name"
    values = ["cmtr-a7qm9ixv-sg"]
  }

  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.main.id]
  }
}

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

resource "aws_instance" "ec2" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t2.micro"

  # elegimos la primera subnet encontrada
  subnet_id = data.aws_subnets.public.ids[0]

  vpc_security_group_ids      = [data.aws_security_group.ssh.id]
  key_name                    = aws_key_pair.keypair.key_name
  associate_public_ip_address = true

  tags = {
    Name    = "cmtr-a7qm9ixv-ec2"
    Project = "epam-tf-lab"
    ID      = "cmtr-a7qm9ixv"
  }
}