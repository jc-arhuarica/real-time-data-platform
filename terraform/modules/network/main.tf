data "aws_availability_zones" "available" {}

resource "aws_vpc" "this" {

  cidr_block           = var.vpc_cidr

  enable_dns_support   = true

  enable_dns_hostnames = true

  tags = merge(

    local.common_tags,

    {

      Name = "${var.project_name}-${var.environment}-vpc"

    }

  )

}

resource "aws_internet_gateway" "this" {

  vpc_id = aws_vpc.this.id

  tags = merge(

    local.common_tags,

    {

      Name = "${var.project_name}-${var.environment}-igw"

    }

  )

}


##Public Subnets

resource "aws_subnet" "public" {

  count = 3

  vpc_id = aws_vpc.this.id

  cidr_block = cidrsubnet(var.vpc_cidr,8,count.index)

  availability_zone = data.aws_availability_zones.available.names[count.index]

  map_public_ip_on_launch = true

  tags = merge(

    local.common_tags,

    {

      Name = "public-${count.index+1}"

    }

  )

}


##Private Subnets
resource "aws_subnet" "private" {

  count = 3

  vpc_id = aws_vpc.this.id

  cidr_block = cidrsubnet(var.vpc_cidr,8,count.index+10)

  availability_zone = data.aws_availability_zones.available.names[count.index]

  tags = merge(

    local.common_tags,

    {

      Name = "private-${count.index+1}"

    }

  )

}


##Elastic IP
resource "aws_eip" "nat" {

  domain = "vpc"

  tags = merge(
    local.common_tags,
    {
      Name = "eip-nat"
    }
  )    

}

##Nat Gateway
resource "aws_nat_gateway" "this" {

  subnet_id = aws_subnet.public[0].id

  allocation_id = aws_eip.nat.id

  depends_on = [

    aws_internet_gateway.this

  ]

  tags = merge(
    local.common_tags,
    {
      Name = "nat-gateway"
    }
  )  

}


##Public Route Table
resource "aws_route_table" "public" {

  vpc_id = aws_vpc.this.id

  tags = merge(
    local.common_tags,
    {
      Name = "public-route-table"
    }
  )

}

resource "aws_route" "internet" {

  route_table_id = aws_route_table.public.id

  destination_cidr_block = "0.0.0.0/0"

  gateway_id = aws_internet_gateway.this.id

}

resource "aws_route_table_association" "public" {

  count = 3

  subnet_id = aws_subnet.public[count.index].id

  route_table_id = aws_route_table.public.id

}

##Private Route Table
resource "aws_route_table" "private" {

  vpc_id = aws_vpc.this.id

  tags = merge(
    local.common_tags,
    {
      Name = "private-route-table"
    }
  )  

}

resource "aws_route" "nat" {

  route_table_id = aws_route_table.private.id

  destination_cidr_block = "0.0.0.0/0"

  nat_gateway_id = aws_nat_gateway.this.id

}

resource "aws_route_table_association" "private" {

  count = 3

  subnet_id = aws_subnet.private[count.index].id

  route_table_id = aws_route_table.private.id

}
