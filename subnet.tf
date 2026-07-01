# Public Subnet 1 — ALB and NAT Gateway live here
resource "aws_subnet" "public" {
  count = length(var.public_subnet_cidrs)

  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnet_cidrs[count.index]
  availability_zone       = var.availability_zones[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name      = "${var.project_name}-public-subnet-${count.index + 1}"
    Type      = "public"
    ManagedBy = "terraform"
  }
}

# Private Subnet — EC2 App Servers and RDS live here
resource "aws_subnet" "private" {
  count = length(var.private_subnet_cidrs)

  vpc_id            = aws_vpc.main.id
  cidr_block        = var.private_subnet_cidrs[count.index]
  availability_zone = var.availability_zones[count.index]

  tags = {
    Name      = "${var.project_name}-private-subnet-${count.index + 1}"
    Type      = "private"
    ManagedBy = "terraform"
  }
}