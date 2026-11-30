output "asg_name" {
  description = "Nom de l Auto Scaling Group"
  value       = aws_autoscaling_group.this.name
}
