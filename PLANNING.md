# Planning – Assignment 1

## Objective

Deploy a minimal but complete AWS environment using Terraform: a VPC with public/private subnets, an internet gateway, routing, a security group, and an EC2 instance.

## File Structure

```
Assignment1/
├── main.tf        # All resource definitions
├── variables.tf   # Input variables with defaults
├── outputs.tf     # Useful output values
├── README.md      # Usage documentation
└── PLANNING.md    # This file
```

## Design Decisions

### Networking
- A single VPC (`10.0.0.0/16`) provides isolation.
- A **public subnet** (`10.0.1.0/24`) is connected to an Internet Gateway via a dedicated route table, enabling internet access.
- A **private subnet** (`10.0.2.0/24`) has no route to the IGW — intended for future private resources (e.g. RDS, internal services).
- Both subnets are placed in the first available AZ using the `aws_availability_zones` data source to avoid hardcoding.

### Compute
- A single `t3.micro` EC2 instance is launched in the public subnet with a public IP.
- Amazon Linux 2 AMI (`ami-051eaec1417c5d4ae`) is used — specific to `eu-central-1`.

### Security Group
- Inbound SSH (22) and HTTP (80) are open from `0.0.0.0/0` for demonstration purposes.
- All outbound traffic is allowed.

### Variables
- All environment-specific values (region, CIDRs, instance type, AMI) are parameterised in `variables.tf` with sensible defaults, making the configuration reusable.

### Outputs
- Key resource IDs and the EC2 public IP are exposed as outputs for easy reference after `terraform apply`.

## Steps Taken

1. Defined the Terraform and AWS provider block with version constraint `~> 5.0`.
2. Created the VPC and Internet Gateway.
3. Created a public route table with a default route (`0.0.0.0/0`) pointing to the IGW.
4. Created public and private subnets, associating the public subnet with the route table.
5. Defined a security group allowing SSH and HTTP inbound traffic.
6. Launched an EC2 instance in the public subnet with the security group attached.
7. Exposed key resource attributes via outputs.
