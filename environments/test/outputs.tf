output "alb_url" {
  description = "URL de l application"
  value       = "http://${module.load_balancer.dns_name}"
}

output "asg_name" {
  description = "Auto Scaling Group"
  value       = module.compute.asg_name
}

output "db_endpoint" {
  description = "Endpoint prive RDS"
  value       = module.database.endpoint
}

output "assets_bucket" {
  description = "Bucket S3"
  value       = module.storage.bucket_name
}
