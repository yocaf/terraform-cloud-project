output "dns_name" {
  description = "Nom DNS de l ALB"
  value       = aws_lb.this.dns_name
}

output "target_group_arn" {
  description = "ARN du Target Group"
  value       = aws_lb_target_group.this.arn
}
