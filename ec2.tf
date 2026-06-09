data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  owners = ["099720109477"]
}

# ----------------------------------------
# EC2 Instance in VPC-A (Public Subnet)
# ----------------------------------------
resource "aws_instance" "web_a" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  subnet_id = aws_subnet.public_a[0].id

  vpc_security_group_ids = [
    aws_security_group.web_sg_a.id
  ]

  key_name = "key-3"

  associate_public_ip_address = true

  tags = {
    Name = var.instance_a_name
  }
}

# ----------------------------------------
# EC2 Instance in VPC-B (Private Subnet)
# ----------------------------------------
resource "aws_instance" "web_b" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  subnet_id = aws_subnet.private_b[0].id

  vpc_security_group_ids = [
    aws_security_group.web_sg_b.id
  ]

  key_name = "key-3"

  tags = {
    Name = var.instance_b_name
  }
}