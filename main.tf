provider "aws" {
  region = "ap-south-2"
}

resource "aws_vpc" "first_vpc" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "first_subnet" {
  vpc_id            = aws_vpc.first_vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "ap-south-2a"
}

resource "aws_security_group" "first_sg" {
  vpc_id = aws_vpc.first_vpc.id

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

resource "aws_instance" "demo_ec2" {
  ami           = data.aws_ami.amazon_linux.id # Amazon Linux 2 (example)
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.first_subnet.id
  vpc_security_group_ids = [aws_security_group.first_sg.id]

  tags = {
    Name = "DemoWebServer"
  }
}

output "public_ip" {
  value = aws_instance.demo_ec2.public_ip
}