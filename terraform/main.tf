
resource "aws_security_group" "novamart_test_sg" {
  name        = "novamart-terraform-test-sg"
  description = "SSH access for NovaMart Terraform test EC2"

  ingress {
    description = "SSH from my IP only"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["182.191.140.237/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "novamart-terraform-test-sg"
  }
}

resource "aws_instance" "novamart_test" {
  ami                    = "ami-08db530dfbc390a60"
  instance_type          = "t3.micro"
  key_name               = "novamart-ec2-key"
  vpc_security_group_ids = [aws_security_group.novamart_test_sg.id]

  tags = {
    Name = "novamart-terraform-test"
  }
}
