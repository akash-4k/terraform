data "aws_availability_zones" "available" {}

resource "aws_vpc_ipam" "main" {
  operating_regions {
    region_name = "ap-south-2"
  }
}

resource "aws_vpc_ipam_pool" "main" {
  address_family = "ipv4"

  ipam_scope_id = aws_vpc_ipam.main.private_default_scope_id

  locale = "ap-south-2"
}

resource "aws_vpc_ipam_pool_cidr" "main" {
  ipam_pool_id = aws_vpc_ipam_pool.main.id

  cidr = "10.0.0.0/8"
}


#-----------
#vpc-1
#-----------
module "vpc_a" {
  source = "terraform-aws-modules/vpc/aws"

  name = var.vpc_a_name

  use_ipam_pool       = true
  ipv4_ipam_pool_id   = aws_vpc_ipam_pool.main.id
  ipv4_netmask_length = 16
  
  depends_on = [aws_vpc_ipam_pool_cidr.main]
}

resource "aws_subnet" "public_a" {
  count = 3

  vpc_id            = module.vpc_a.vpc_id
  availability_zone = data.aws_availability_zones.available.names[count.index]

  cidr_block = cidrsubnet(
    module.vpc_a.vpc_cidr_block,
    8,
    count.index
  )

  tags = {
    Name = "${var.vpc_a_name}-public-${count.index + 1}"
  }
}

resource "aws_subnet" "private_a" {
  count = 2

  vpc_id            = module.vpc_a.vpc_id
  availability_zone = data.aws_availability_zones.available.names[count.index]

  cidr_block = cidrsubnet(
    module.vpc_a.vpc_cidr_block,
    8,
    count.index + 3
  )

  tags = {
    Name = "${var.vpc_a_name}-private-${count.index + 1}"
  }
}




#---------
#vpc-2
#---------
module "vpc_b" {
  source = "terraform-aws-modules/vpc/aws"

  name = var.vpc_b_name

  use_ipam_pool       = true
  ipv4_ipam_pool_id   = aws_vpc_ipam_pool.main.id
  ipv4_netmask_length = 16
  
  depends_on = [aws_vpc_ipam_pool_cidr.main]  
}

resource "aws_subnet" "public_b" {
  count = 3

  vpc_id            = module.vpc_b.vpc_id
  availability_zone = data.aws_availability_zones.available.names[count.index]

  cidr_block = cidrsubnet(
    module.vpc_b.vpc_cidr_block,
    8,
    count.index
  )

  tags = {
    Name = "${var.vpc_b_name}-public-${count.index + 1}"
  }
}

resource "aws_subnet" "private_b" {
  count = 2

  vpc_id            = module.vpc_b.vpc_id
  availability_zone = data.aws_availability_zones.available.names[count.index]

  cidr_block = cidrsubnet(
    module.vpc_b.vpc_cidr_block,
    8,
    count.index + 3
  )

  tags = {
    Name = "${var.vpc_b_name}-private-${count.index + 1}"
  }
}



#---------------
# peering
#---------------
resource "aws_vpc_peering_connection" "peer" {
  vpc_id      = module.vpc_a.vpc_id
  peer_vpc_id = module.vpc_b.vpc_id

  auto_accept = true

  tags = {
    Name = "vpc-a-to-vpc-b"
  }
}



