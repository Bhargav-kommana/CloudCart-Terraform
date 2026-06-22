# Public Route Table
resource "aws_route_table" "public_rt" {

  vpc_id = aws_vpc.cloudcart_vpc.id

  route {

    cidr_block = "0.0.0.0/0"

    gateway_id = aws_internet_gateway.igw.id

  }

  tags = {

    Name = "CloudCart-Public-RT"

  }

}

# Associate Public Subnet 1
resource "aws_route_table_association" "public_subnet_1" {

  subnet_id = aws_subnet.public_subnet_1.id

  route_table_id = aws_route_table.public_rt.id

}

# Associate Public Subnet 2
resource "aws_route_table_association" "public_subnet_2" {

  subnet_id = aws_subnet.public_subnet_2.id

  route_table_id = aws_route_table.public_rt.id

}