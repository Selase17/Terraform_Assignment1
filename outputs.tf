
# VPC ID — useful for referencing the VPC in other modules or stacks
output "vpc_id" {
  description = "ID of the created VPC"
  value       = aws_vpc.main.id
}

# Public subnet ID — needed when launching additional resources in the public subnet
output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = aws_subnet.public.id
}

# Private subnet ID — needed when launching resources that should not be internet-facing
output "private_subnet_id" {
  description = "ID of the private subnet"
  value       = aws_subnet.private.id
}

# EC2 instance ID — used to identify or manage the instance after deployment
output "ec2_instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.example.id
}

# EC2 public IP — use this to SSH into or access the instance over the internet
output "ec2_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.example.public_ip
}
