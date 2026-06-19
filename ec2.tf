##########
#Web server-1
###########
resource "aws_instance" "web_server_1" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.public_subnet_1.id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
key_name      = "user"
  tags = {
    Name = "web-server-1"
  }
}

##########
#Web server-2
###########

resource "aws_instance" "web_server_2" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.public_subnet_2.id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
key_name      = "user"

  tags = {
    Name = "web-server-2"
  }
}


##########
#App server-1
###########
resource "aws_instance" "app_server_1" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.private_subnet_1.id
  vpc_security_group_ids = [aws_security_group.app_sg.id]
key_name      = "user"

  tags = {
    Name = "app-server-1"
  }
}


##########
#App server-2
###########
resource "aws_instance" "app_server_2" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.private_subnet_2.id
  vpc_security_group_ids = [aws_security_group.app_sg.id]
key_name      = "user"

  tags = {
    Name = "app-server-2"
  }
}
