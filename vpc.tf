resource "aws_vpc" "July-vpc" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = "July-vpc"
  }
}

resource "aws_subnet" "public-sub1" {
  vpc_id     = aws_vpc.July-vpc.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "public-sub1"
  }
}

resource "aws_subnet" "private-sub1" {
  vpc_id     = aws_vpc.July-vpc.id
  cidr_block = "10.0.2.0/24"

  tags = {
    Name = "private-sub1"
  }
}

resource "aws_route_table" "public-rt" {
  vpc_id = aws_vpc.July-vpc.id

  tags = {
    Name = "public-rt"
  }
}

resource "aws_route_table" "private-rt" {
  vpc_id = aws_vpc.July-vpc.id

  tags = {
    Name = "private-rt"
  }
}

resource "aws_route_table_association" "public-route-1-assoc" {
  subnet_id      = aws_subnet.public-sub1.id
  route_table_id = aws_route_table.public-rt.id
}

resource "aws_route_table_association" "private-route-3-assoc" {
  subnet_id      = aws_subnet.private-sub1.id
  route_table_id = aws_route_table.private-rt.id
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.July-vpc.id

  tags = {
    Name = "igw"
  }
}

resource "aws_route" "public-route" {
  route_table_id         = aws_route_table.public-rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}
