output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.cloudcart_vpc.id
}

output "vpc_cidr" {
  description = "VPC CIDR Block"
  value       = aws_vpc.cloudcart_vpc.cidr_block
}