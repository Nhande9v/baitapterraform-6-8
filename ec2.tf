resource "aws_instance" "web_server" {
  ami   = "ami-060e277c0d4cce553"
  instance_type = "t3.small"

  subnet_id = module.vpc.public_subnet_id

  vpc_security_group_ids = [module.security.web_sg_id]

  tags = {
    Name = "web-server"
  }
}