variable "aws_region" {
  description = "Region de deploiement"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Nom de l environnement"
  type        = string

  validation {
    condition     = contains(["dev", "test", "prod"], var.environment)
    error_message = "environment doit etre dev, test ou prod."
  }
}

variable "project_name" {
  description = "Prefixe de nommage"
  type        = string
  default     = "cloud5"
}

variable "owner" {
  description = "Responsable"
  type        = string
  default     = "youssef-ati"
}

variable "vpc_cidr" {
  description = "Bloc reseau principal (/16)"
  type        = string

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0)) && endswith(var.vpc_cidr, "/16")
    error_message = "vpc_cidr doit etre un bloc /16 valide."
  }
}

variable "instance_type" {
  description = "Type d instance"
  type        = string
  default     = "t3.micro"
}

variable "min_size" {
  description = "Nombre minimal d instances"
  type        = number
  default     = 2

  validation {
    condition     = var.min_size >= 2
    error_message = "Au moins 2 instances."
  }
}

variable "max_size" {
  description = "Nombre maximal d instances"
  type        = number
  default     = 4
}

variable "db_instance_class" {
  description = "Classe RDS"
  type        = string
  default     = "db.t3.micro"
}

variable "db_multi_az" {
  description = "RDS Multi-AZ"
  type        = bool
  default     = false
}
