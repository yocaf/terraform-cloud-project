variable "name_prefix" {
  description = "Prefixe de nommage <projet>-<environnement>"
  type        = string
}

variable "vpc_id" {
  description = "ID du VPC"
  type        = string
}

variable "instance_profile_name" {
  description = "Profil IAM existant pour les instances"
  type        = string
  default     = "LabInstanceProfile"
}
