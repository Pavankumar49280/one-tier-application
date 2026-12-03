resource "aws_vpc" "myvpc" {
  tags = {
    Name = "myvpc"
  }
  cidr_block           = "10.0.0.0/16"
  instance_tenancy     = "default"
  enable_dns_hostnames = true
  enable_dns_support   = true
}

resource "aws_subnet" "mysubnet" {
  tags = {
    Name                                 = "mysubnet"
    "kubernetes.io/role/elb"             = "1"
    "kubernetes.io/cluster/one-tier-eks" = "shared"
  }
  vpc_id                  = aws_vpc.myvpc.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "us-east-2a"
}

resource "aws_subnet" "my_subnet2" {
  tags = {
    Name                                 = "my_subnet2"
    "kubernetes.io/role/elb"             = "1"
    "kubernetes.io/cluster/one-tier-eks" = "shared"
  }
  vpc_id                  = aws_vpc.myvpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "us-east-2b"
  map_public_ip_on_launch = true
}

resource "aws_internet_gateway" "myigw" {
  tags = {
    Name = "myigw"
  }
  vpc_id = aws_vpc.myvpc.id
}

resource "aws_route_table" "myrt" {
  tags = {
    Name = "myrt"
  }
  vpc_id = aws_vpc.myvpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.myigw.id
  }
}

resource "aws_route_table_association" "myrta" {
  subnet_id      = aws_subnet.mysubnet.id
  route_table_id = aws_route_table.myrt.id
}

resource "aws_route_table_association" "myrta2" {
  subnet_id      = aws_subnet.my_subnet2.id
  route_table_id = aws_route_table.myrt.id
}