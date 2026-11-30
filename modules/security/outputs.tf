output "alb_sg_id" {
  description = "SG de l ALB"
  value       = aws_security_group.alb.id
}

output "app_sg_id" {
  description = "SG applicatif"
  value       = aws_security_group.app.id
}

output "db_sg_id" {
  description = "SG base de donnees"
  value       = aws_security_group.db.id
}

output "instance_profile_name" {
  description = "Profil IAM des instances"
  value       = data.aws_iam_instance_profile.app.name
}
