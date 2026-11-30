variable "name_prefix" {
  description = "Prefixe de nommage <projet>-<environnement>"
  type        = string
}

variable "vpc_id" {
  description = "ID du VPC"
  type        = string
}

variable "subnet_ids" {
  description = "Sous-reseaux publics"
  type        = list(string)
}

variable "security_group_id" {
  description = "SG de l ALB"
  type        = string
}
