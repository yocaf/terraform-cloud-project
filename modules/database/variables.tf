variable "name_prefix" {
  description = "Prefixe de nommage <projet>-<environnement>"
  type        = string
}

variable "subnet_ids" {
  description = "Sous-reseaux prives DB"
  type        = list(string)
}

variable "security_group_id" {
  description = "SG base de donnees"
  type        = string
}

variable "instance_class" {
  description = "Classe RDS"
  type        = string
}

variable "multi_az" {
  description = "Active le Multi-AZ"
  type        = bool
  default     = false
}
