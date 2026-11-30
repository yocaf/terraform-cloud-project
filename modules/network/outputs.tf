output "vpc_id" {
  description = "ID du VPC"
  value       = aws_vpc.this.id
}

output "public_subnet_ids" {
  description = "Sous-reseaux publics"
  value       = aws_subnet.public[*].id
}

output "app_subnet_ids" {
  description = "Sous-reseaux applicatifs"
  value       = aws_subnet.app[*].id
}

output "db_subnet_ids" {
  description = "Sous-reseaux base de donnees"
  value       = aws_subnet.db[*].id
}

output "nat_gateway_id" {
  description = "ID de la NAT Gateway"
  value       = aws_nat_gateway.this.id
}
