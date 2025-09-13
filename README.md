# 🚀 Proyecto  – EC2 con IAM Role (Terraform + AWS Free Tier)

## 🎯 Objetivo
Este proyecto demuestra cómo desplegar con **Terraform** una infraestructura mínima en AWS aplicando **principios de seguridad profesional**:

- VPC con subnet pública e Internet Gateway  
- Security Group con regla SSH abierta (para demo)  
- Instancia **EC2 (Ubuntu 22.04, t2.micro – Free Tier)**  
- **IAM Role** con **política personalizada de acceso a S3**  
- **Instance Profile** que enlaza EC2 ↔ IAM Role  
- La instancia obtiene permisos **sin credenciales locales (`aws configure`)**  

👉 La EC2 puede **listar/ver objetos únicamente en el bucket** `pruebaterraformdiego`  
👉 Cualquier intento de acceder a otros buckets devuelve `AccessDenied`.  

---

## 🖼️ Arquitectura

```text
        ┌───────────────────────────┐
        │        AWS VPC            │
        │  (CIDR 10.0.0.0/16)       │
        │                           │
        │   ┌───────────────────┐   │
        │   │  Public Subnet    │   │
        │   │  (10.0.1.0/24)    │   │
        │   │                   │   │
        │   │   ┌───────────┐   │   │
Internet ───▶   │   EC2     │   │   │
        │   │   │ Ubuntu    │   │   │
        │   │   │ Role: S3RO│───┼───▶ S3 Bucket 
        │   │   └───────────┘   │   │  pruebaterraformdiego
        │   │      ^            │   │
        │   │      │            │   │
        │   │ InstanceProfile   │   │
        │   └───────────────────┘   │
        └───────────────────────────┘
```

---

## 📂 Estructura del código

```
project-3-ec2-iam-role/
 ├── main.tf          # Provider AWS
 ├── vpc.tf           # Red (VPC, Subnet pública, IGW, rutas)
 ├── security.tf      # Security Group (SSH abierto en 22)
 ├── iam.tf           # Role + Policy custom S3 + Instance Profile
 ├── ec2.tf           # EC2 con IAM Role e instalación AWS CLI
 ├── outputs.tf       # Resultados útiles (IP, ARN, bucket name…)
 ├── variables.tf     # Variables parametrizadas
 └── README.md        # Documentación del proyecto
```

---

## ⚙️ Requisitos
- [Terraform](https://developer.hashicorp.com/terraform/downloads) >= 1.5  
- [AWS CLI](https://aws.amazon.com/cli/) configurado  
- Cuenta AWS (Free Tier)  
- Haber creado un **par de claves (`.pem`)** en AWS (ej: `pruebaec2.pem`) y referenciarlo en `ec2.tf -> key_name`

---

## 🚀 Uso

### 1. Inicializar Terraform
```bash
terraform init
```

### 2. Planificar cambios
```bash
terraform plan
```

### 3. Aplicar
```bash
terraform apply -auto-approve
```

---

## 📤 Outputs de ejemplo

Al finalizar `apply`, Terraform devuelve información clave:

```
ec2_instance_id          = "i-0abc123def4567"
ec2_public_ip            = "34.210.111.99"
s3_bucket_name           = "pruebaterraformdiego"
iam_role_arn             = "arn:aws:iam::123456789012:role/P3-EC2S3ReadOnlyRole"
iam_policy_arn           = "arn:aws:iam::123456789012:policy/EC2S3ReadOnlyCustom"
iam_instance_profile_arn = "arn:aws:iam::123456789012:instance-profile/P3-EC2S3ReadOnlyInstanceProfile"
```

---

## 🔑 Validación práctica

1. Conectar a la EC2 vía SSH:
```bash
ssh -i "pruebaterraform.pem" ubuntu@<ec2_public_ip>
```

2. Verificar CLI instalado:
```bash
aws --version
```

3. Listar el bucket permitido:
```bash
aws s3 ls s3://pruebaterraformdiego
```
✅ Funciona.

4. Intentar listar todos los buckets:
```bash
aws s3 ls
```
❌ Devuelve `AccessDenied` (correcto, política aplicada).  

---

## 🏆 Aprendizajes clave
- Uso de **Terraform** para orquestar AWS.  
- **IAM Roles + Policies customizadas** para aplicar **Principio de Mínimo Privilegio**.  
- **Instance Profile** como puente entre EC2 y IAM Role.  
- Seguridad: nunca usar credenciales en servidores → siempre roles temporales.  
- Separación de código en Terraform (archivos específicos) para proyecto limpio y mantenible.  

---

## ✨ Autor
👨‍💻 **Diego Nieto**  
Proyecto realizado durante formación en **Cloud & DevOps con Terraform + AWS**.  
Portfolio personal en GitHub y prácticas en entorno **Free Tier**.  
