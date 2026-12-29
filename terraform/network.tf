resource "aws_vpc" "openstack_infra_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  tags                 = { Name = "openstack-infra" }
}

resource "aws_subnet" "management" {
  vpc_id            = aws_vpc.openstack_infra_vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "eu-west-3a"
  tags              = { Name = "openstack-infra-management" }
}

resource "aws_internet_gateway" "openstack_infra_gateway" {
  vpc_id = aws_vpc.openstack_infra_vpc.id
  tags   = { Name = "openstack-infra" }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.openstack_infra_vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.openstack_infra_gateway.id
  }
  tags = { Name = "openstack-infra-public" }
}

resource "aws_route_table_association" "management" {
  subnet_id      = aws_subnet.management.id
  route_table_id = aws_route_table.public.id
}