#----------------------
#for route table a
#----------------------
//------ public -------

resource "aws_route_table" "public_a" {
  vpc_id = module.vpc_a.vpc_id

  tags = {
    Name = "${var.vpc_a_name}-public-rt"
  }
}

resource "aws_route" "public_internet_a" {
  route_table_id         = aws_route_table.public_a.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw_a.id
}

resource "aws_route_table_association" "public_a" {
  count          = 3
  subnet_id      = aws_subnet.public_a[count.index].id
  route_table_id = aws_route_table.public_a.id
}



//----- private ------

resource "aws_route_table" "private_a" {
  vpc_id = module.vpc_a.vpc_id

  tags = {
    Name = "${var.vpc_a_name}-private-rt"
  }
}

resource "aws_route" "private_internet_a" {
  route_table_id         = aws_route_table.private_a.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat_a.id
}

resource "aws_route_table_association" "private_a" {
  count          = 2
  subnet_id      = aws_subnet.private_a[count.index].id
  route_table_id = aws_route_table.private_a.id
}


resource "aws_route" "peer_a_to_b_private" {
  route_table_id            = aws_route_table.private_a.id
  destination_cidr_block    = module.vpc_b.vpc_cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.peer.id
}


#----------------------
#for route table b
#----------------------
//------ public -------

resource "aws_route_table" "public_b" {
  vpc_id = module.vpc_b.vpc_id

  tags = {
    Name = "${var.vpc_b_name}-public-rt"
  }
}

resource "aws_route" "public_internet_b" {
  route_table_id         = aws_route_table.public_b.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw_b.id
}

resource "aws_route_table_association" "public_b" {
  count          = 3
  subnet_id      = aws_subnet.public_b[count.index].id
  route_table_id = aws_route_table.public_b.id
}



//----- private ------

resource "aws_route_table" "private_b" {
  vpc_id = module.vpc_b.vpc_id

  tags = {
    Name = "${var.vpc_b_name}-private-rt"
  }
}

resource "aws_route" "private_internet_b" {
  route_table_id         = aws_route_table.private_b.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat_b.id
}

resource "aws_route_table_association" "private_b" {
  count          = 2
  subnet_id      = aws_subnet.private_b[count.index].id
  route_table_id = aws_route_table.private_b.id
}


resource "aws_route" "peer_b_to_a_private" {
  route_table_id            = aws_route_table.private_b.id
  destination_cidr_block    = module.vpc_a.vpc_cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.peer.id
}

