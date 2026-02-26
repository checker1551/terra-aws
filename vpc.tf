resource "aws_vpc" "myvpc" {
    cidr_block = "10.0.0.0/16"

    tags = {
      Name="myvpc"
    }
}

resource "aws_subnet" "public_subnet" {
    availability_zone = "ap-south-1a"
    vpc_id = aws_vpc.myvpc.id
    cidr_block = "10.0.1.0/24"
    map_public_ip_on_launch = true

    tags = {
        Name ="public_subnet"
    }

  
}

resource "aws_internet_gateway" "task-igw" {
    vpc_id = aws_vpc.myvpc.id

    tags = {
      Name= "task-igw"
    }
  
}

resource "aws_route_table" "task-rt" {
    vpc_id = aws_vpc.myvpc.id

    tags = {
      Name= "task-rt"
    }

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.task-igw.id
    }
  }

resource "aws_route_table_association" "sub-1-rta" {
    subnet_id = aws_subnet.public_subnet.id
    route_table_id = aws_route_table.task-rt.id
  
}
