# Assignment 1 – AWS Infrastructure with Terraform

Provisions a basic AWS network and compute setup using Terraform.

## Resources Created

| Resource | Name | Description |
|---|---|---|
| VPC | `Terraform-vpc` | `10.0.0.0/16` |
| Internet Gateway | `Terraform-igw` | Attached to the VPC |
| Public Route Table | `Terraform-public-rt` | Routes `0.0.0.0/0` → IGW |
| Public Subnet | `Terraform-public-subnet` | `10.0.1.0/24`, auto-assigns public IPs |
| Private Subnet | `Terraform-private-subnet` | `10.0.2.0/24`, no public IP |
| Security Group | `Terraform-ec2-sg` | Allows SSH (22) and HTTP (80) inbound |
| EC2 Instance | `Terraform-ec2` | `t3.micro`, Amazon Linux 2, placed in public subnet |

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads) >= 1.0
- AWS credentials configured (`aws configure` or environment variables)
- Region: `eu-central-1` (default)

## Usage

```bash
terraform init
terraform plan
terraform apply
terraform destroy   # to tear down
```

## Variables

| Variable | Default | Description |
|---|---|---|
| `aws_region` | `eu-central-1` | AWS region |
| `vpc_cidr` | `10.0.0.0/16` | VPC CIDR block |
| `public_subnet_cidr` | `10.0.1.0/24` | Public subnet CIDR |
| `private_subnet_cidr` | `10.0.2.0/24` | Private subnet CIDR |
| `instance_type` | `t3.micro` | EC2 instance type |
| `ami_id` | `ami-051eaec1417c5d4ae` | Amazon Linux 2 AMI (eu-central-1) |

## Outputs

- `vpc_id` – ID of the created VPC
- `public_subnet_id` – ID of the public subnet
- `private_subnet_id` – ID of the private subnet
- `ec2_instance_id` – ID of the EC2 instance
- `ec2_public_ip` – Public IP of the EC2 instance
