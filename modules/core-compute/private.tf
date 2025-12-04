# Subnets Privés
resource "aws_subnet" "private_01" {
  vpc_id = aws_vpc.main.id
  cidr_block = var.private-01-subnet
  availability_zone = data.aws_availability_zones.available.names[0]

  tags = {
    Name = "${var.project_name}-private-01"
    "kubernetes.io/role/internal-elb" = "1"
  }
}

resource "aws_subnet" "private_02" {
  vpc_id = aws_vpc.main.id
  cidr_block = var.private-02-subnet
  availability_zone = data.aws_availability_zones.available.names[1]


  tags = {
    Name = "${var.project_name}-private-02"
    "kubernetes.io/role/internal-elb" = "1"
  }
}

resource "aws_subnet" "private_03" {
  vpc_id = aws_vpc.main.id

  cidr_block = var.private-03-subnet
  availability_zone = data.aws_availability_zones.available.names[2]

  tags = {
    Name = "${var.project_name}-private-03"
    "kubernetes.io/role/internal-elb" = "1"
  }
}