output "bucket_name" {
  description = "Nom du bucket"
  value       = terraform_data.bucket.output
}
