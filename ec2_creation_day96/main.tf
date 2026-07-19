resource "tls_private_key" "ec2_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# 2. Register the public key component with AWS EC2
resource "aws_key_pair" "aws_ec2_key" {
  key_name   = "nautilus-kp"
  public_key = tls_private_key.ec2_key.public_key_openssh
}

# 3. Save the private key locally for SSH access
resource "local_file" "private_key_pem" {
  content         = tls_private_key.ec2_key.private_key_pem
  filename        = "${path.module}/my-ec2-key.pem"
  file_permission = "0400" # Restrict file access to owner only
}


resource "aws_instance" "nautilus" {
  ami           = "ami-0c101f26f147fa7fd"
  instance_type = "t2.micro"
  key_name      = aws_key_pair.aws_ec2_key.key_name
  tags = {
    Name = "nautilus-ec2"
  }
}

