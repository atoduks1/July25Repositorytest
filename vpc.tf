resource "aws_vpc" "july_vpc_terra" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = "July-vpc-Terra"
  }
}

# Subnets
resource "aws_subnet" "public_sub1" {
  vpc_id                  = aws_vpc.july_vpc_terra.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true

  tags = {
    Name = "public-sub1"
  }
}

resource "aws_subnet" "private_sub1" {
  vpc_id     = aws_vpc.july_vpc_terra.id
  cidr_block = "10.0.2.0/24"

  tags = {
    Name = "private-sub1"
  }
}

# Route tables
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.july_vpc_terra.id

  tags = {
    Name = "public-rt"
  }
}

resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.july_vpc_terra.id

  tags = {
    Name = "private-rt"
  }
}

# Associations
resource "aws_route_table_association" "public_rt_1" {
  subnet_id      = aws_subnet.public_sub1.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "private_rt_1" {
  subnet_id      = aws_subnet.private_sub1.id
  route_table_id = aws_route_table.private_rt.id
}

# Internet Gateway
resource "aws_internet_gateway" "july_vpc_terra_igw" {
  vpc_id = aws_vpc.july_vpc_terra.id

  tags = {
    Name = "igw"
  }
}

# Public default route
resource "aws_route" "public_route_terra" {
  route_table_id         = aws_route_table.public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.july_vpc_terra_igw.id
}