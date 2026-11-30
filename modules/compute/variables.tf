variable "name_prefix" {
  description = "Prefixe de nommage <projet>-<environnement>"
  type        = string
}

variable "subnet_ids" {
  description = "Sous-reseaux applicatifs prives"
  type        = list(string)
}

variable "security_group_id" {
  description = "SG applicatif"
  type        = string
}

variable "instance_profile_name" {
  description = "Profil IAM"
  type        = string
}

variable "target_group_arn" {
  description = "ARN du Target Group"
  type        = string
}

variable "instance_type" {
  description = "Type d instance"
  type        = string
}

variable "min_size" {
  description = "Nombre minimal d instances"
  type        = number
}

variable "max_size" {
  description = "Nombre maximal d instances"
  type        = number
}

variable "tags" {
  description = "Tags communs"
  type        = map(string)
}
