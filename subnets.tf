resource "aws_subnet" "public_subnet_1" {
  vpc_id                  = aws_vpc.cloudcart_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "CloudCart-Public-Subnet-1"
  }
}

# -----------------------------
# Public Subnet 2
# -----------------------------
resource "aws_subnet" "public_subnet_2" {
  vpc_id                  = aws_vpc.cloudcart_vpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true

  tags = {
    Name = "CloudCart-Public-Subnet-2"
  }
}

# -----------------------------
# Private Subnet 1
# -----------------------------
resource "aws_subnet" "private_subnet_1" {
  vpc_id            = aws_vpc.cloudcart_vpc.id
  cidr_block        = "10.0.3.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "CloudCart-Private-Subnet-1"
  }
}

# -----------------------------
# Private Subnet 2
# -----------------------------
resource "aws_subnet" "private_subnet_2" {
  vpc_id            = aws_vpc.cloudcart_vpc.id
  cidr_block        = "10.0.4.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "CloudCart-Private-Subnet-2"
  }
}