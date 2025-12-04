# Subnets Publics
resource "aws_subnet" "public_01" {

  vpc_id = aws_vpc.main.id
  cidr_block = var.public-01-subnet
  availability_zone = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-public-01"
    "kubernetes.io/role/elb" = "1"
  }
}

resource "aws_subnet" "public_02" {
  vpc_id = aws_vpc.main.id
  cidr_block = var.public-02-subnet
  availability_zone = data.aws_availability_zones.available.names[1]
  map_public_ip_on_launch = true

  tags = {
    Name                     = "${var.project_name}-public-02"
    "kubernetes.io/role/elb" = "1"

  }
}

resource "aws_subnet" "public_03" {
  vpc_id = aws_vpc.main.id
  cidr_block = var.public-03-subnet
  availability_zone = data.aws_availability_zones.available.names[2]
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-public-03"
    "kubernetes.io/role/elb" = "1"
  }
}

# Internet gateway
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id
  tags = { Name = "${var.project_name}-igw" }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }
  tags = { Name = "${var.project_name}-rt-public" }
}

resource "aws_route_table_association" "public_01" {
  subnet_id = aws_subnet.public_01.id

  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public_02" {
  subnet_id     = aws_subnet.public_02.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public_03" {
  subnet_id      = aws_subnet.public_03.id

  route_table_id = aws_route_table.public.id
}
