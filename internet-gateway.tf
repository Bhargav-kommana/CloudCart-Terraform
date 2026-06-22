resource "aws_internet_gateway" "igw" {

  vpc_id = aws_vpc.cloudcart_vpc.id

  tags = {
    Name = "CloudCart-IGW"
  }

}