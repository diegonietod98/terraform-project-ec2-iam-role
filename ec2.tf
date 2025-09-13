resource "aws_instance" "web_role" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  key_name               = "pruebaec2" # 👈 tu par de claves creado en AWS

  # Asociamos el Instance Profile (para usar el Role IAM)
  iam_instance_profile    = aws_iam_instance_profile.ec2_instance_profile.name

  user_data = <<-EOF
              #!/bin/bash
              apt-get update -y
              apt-get install -y awscli
              echo "EC2 con IAM Role funcionando!" > /home/ubuntu/role_check.txt
              EOF

  tags = {
    Name = "P3-EC2-IAMRole"
  }
}
