 resource "aws_instance" "backend" {
  ami = var.ami
  instance_type = var.instance_type
  key_name = var.key_name 
  subnet_id = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  user_data = <<-EOF
              #!/bin/bash
              set -e
              sudo yum update -y
              sudo yum install -y nodejs
              sudo npm install -g pm2
              yum install git -y
              yum install mariadb105-server -y
              EOF
  tags = {
    Name = "backend-private"
  }
  associate_public_ip_address = var.associate_public_ip_address
  }