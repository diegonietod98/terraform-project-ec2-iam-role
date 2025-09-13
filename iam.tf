# ------------------------------
# IAM Role que puede ser asumido por EC2
# ------------------------------
resource "aws_iam_role" "ec2_s3_readonly_role" {
  name = "P3-EC2S3ReadOnlyRole"

  assume_role_policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "Service": "ec2.amazonaws.com"
      },
      "Action": "sts:AssumeRole"
    }
  ]
}
EOF
}

# ------------------------------
# Policy Custom: SOLO lectura sobre bucket específico
# ------------------------------
resource "aws_iam_policy" "s3_custom_policy" {
  name        = "EC2S3ReadOnlyCustom"
  description = "Permisos de solo lectura para el bucket pruebaterraformdiego"

  policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "ListSpecificBucket",
      "Effect": "Allow",
      "Action": "s3:ListBucket",
      "Resource": "arn:aws:s3:::pruebaterraformdiego"
    },
    {
      "Sid": "ReadObjectsInSpecificBucket",
      "Effect": "Allow",
      "Action": "s3:GetObject",
      "Resource": "arn:aws:s3:::pruebaterraformdiego/*"
    }
  ]
}
EOF
}

# ------------------------------
# Attachment: unimos Policy al Role
# ------------------------------
resource "aws_iam_role_policy_attachment" "s3_custom_attach" {
  role       = aws_iam_role.ec2_s3_readonly_role.name
  policy_arn = aws_iam_policy.s3_custom_policy.arn
}

# ------------------------------
# Instance Profile (puente entre IAM Role y EC2)
# ------------------------------
resource "aws_iam_instance_profile" "ec2_instance_profile" {
  name = "P3-EC2S3ReadOnlyInstanceProfile"
  role = aws_iam_role.ec2_s3_readonly_role.name
}
