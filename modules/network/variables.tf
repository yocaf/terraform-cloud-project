variable "name_prefix" {
  description = "Prefixe de nommage <projet>-<environnement>"
  type        = string
}

variable "vpc_cidr" {
  description = "Bloc CIDR du VPC"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "CIDR des 2 sous-reseaux publics"
  type        = list(string)
}

variable "app_subnet_cidrs" {
  description = "CIDR des 2 sous-reseaux applicatifs"
  type        = list(string)
}

variable "db_subnet_cidrs" {
  description = "CIDR des 2 sous-reseaux base de donnees"
  type        = list(string)
}
