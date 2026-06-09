#---------------
#Gateway for a
#---------------
resource "aws_internet_gateway" "igw_a" {
  vpc_id = module.vpc_a.vpc_id

  tags = {
    Name = "${var.vpc_a_name}-igw"
  }
}

resource "aws_eip" "nat_a" {
  domain = "vpc"

  tags = {
    Name = "${var.vpc_a_name}-nat-eip"
  }
}

resource "aws_nat_gateway" "nat_a" {
  allocation_id = aws_eip.nat_a.id
  subnet_id     = aws_subnet.public_a[0].id

  depends_on = [
    aws_internet_gateway.igw_a
  ]

  tags = {
    Name = "${var.vpc_a_name}-nat"
  }
}

#---------------
#Gateway for b
#---------------
resource "aws_internet_gateway" "igw_b" {
  vpc_id = module.vpc_b.vpc_id

  tags = {
    Name = "${var.vpc_b_name}-igw"
  }
}


resource "aws_eip" "nat_b" {
  domain = "vpc"

  tags = {
    Name = "${var.vpc_b_name}-nat-eip"
  }
}

resource "aws_nat_gateway" "nat_b" {
  allocation_id = aws_eip.nat_b.id
  subnet_id     = aws_subnet.public_b[0].id

  depends_on = [
    aws_internet_gateway.igw_b
  ]

  tags = {
    Name = "${var.vpc_b_name}-nat"
  }
}