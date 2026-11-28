# App tier: one private route table per AZ, 0.0.0.0/0 -> NAT in the same AZ
resource "aws_route_table" "app_private" {
  count  = length(var.app_subnet_cidrs)
  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.main[count.index].id
  }

  tags = {
    Name = "${var.name_prefix}-app-private-rt-${count.index + 1}"
  }
}

resource "aws_route_table_association" "app_private" {
  count = length(aws_subnet.app)

  subnet_id      = aws_subnet.app[count.index].id
  route_table_id = aws_route_table.app_private[count.index].id
}

# DB tier: fully isolated route table (no route to the internet)
resource "aws_route_table" "db_private" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.name_prefix}-db-private-rt"
  }
}

resource "aws_route_table_association" "db_private" {
  count = length(aws_subnet.db)

  subnet_id      = aws_subnet.db[count.index].id
  route_table_id = aws_route_table.db_private.id
}
