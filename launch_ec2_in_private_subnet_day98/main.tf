
## create vpc
resource "aws_vpc" "main" {
  cidr_block       = var.KKE_VPC_CIDR
  

  tags = {
    Name = "devops-priv-vpc"
  }
}

##subnet
resource "aws_subnet" "main" {
  vpc_id     = aws_vpc.main.id
  cidr_block = var.KKE_SUBNET_CIDR
  map_public_ip_on_launch = false

  tags = {
    Name = "devops-priv-subnet"
  }
}

## create security_groups
resource "aws_security_group" "ec2_sg" {
  name   = "ec2-sg"
  vpc_id = aws_vpc.main.id

  

  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [var.KKE_VPC_CIDR]
  }
}


## create ec2
resource "aws_instance" "ec2_main"{
  ami           = "ami-0c101f26f147fa7fd" (use random ami for this qn)
  instance_type = "t2.micro"
  subnet_id     = aws_subnet.main.id

  tags = {
    Name = "devops-priv-ec2"
  }
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  depends_on = [ aws_security_group.ec2_sg ]
}
