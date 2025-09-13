# ID de la instancia
output "ec2_instance_id" {
  description = "ID de la instancia EC2 con IAM Role"
  value       = aws_instance.web_role.id
}

# IP pública para conectarte por SSH
output "ec2_public_ip" {
  description = "Dirección IP pública de la EC2 (usada para SSH o pruebas CLI)"
  value       = aws_instance.web_role.public_ip
}

# Nombre del bucket permitido
output "s3_bucket_name" {
  description = "Nombre del bucket S3 al que la instancia tiene acceso (sólo leer)"
  value       = "pruebaterraformdiego"
}

# ARN del role IAM
output "iam_role_arn" {
  description = "ARN del IAM Role asociado a la EC2"
  value       = aws_iam_role.ec2_s3_readonly_role.arn
}

# ARN del policy custom
output "iam_policy_arn" {
  description = "ARN de la política custom S3 asociada al role"
  value       = aws_iam_policy.s3_custom_policy.arn
}

# ARN del instance profile
output "iam_instance_profile_arn" {
  description = "ARN del Instance Profile usado en la EC2"
  value       = aws_iam_instance_profile.ec2_instance_profile.arn
}
