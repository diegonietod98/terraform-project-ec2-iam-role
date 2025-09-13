resource "aws_security_group" "ec2_sg" {
  vpc_id = aws_vpc.main.id
  name   = "P3-ec2-sg"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # ⚠️ abrir solo tu IP en real
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "P3-EC2-SG" }
}
