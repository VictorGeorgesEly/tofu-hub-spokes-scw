variable "env" {
  description = "Nom de l'environnement"
  type        = string
}

variable "spoke_name" {
  description = "Nom fonctionnel du spoke (pour les libellés de routes)"
  type        = string
}

variable "hub_vpc_id" {
  description = "ID du VPC hub"
  type        = string
}

variable "hub_project_id" {
  description = "ID du project Scaleway du hub"
  type        = string
}

variable "hub_cidrs" {
  description = "Liste des CIDRs des réseaux privés du hub (pour les routes spoke → hub)"
  type        = list(string)
}

variable "spoke_vpc_id" {
  description = "ID du VPC spoke"
  type        = string
}

variable "spoke_project_id" {
  description = "ID du project Scaleway du spoke"
  type        = string
}

variable "spoke_cidrs" {
  description = "Liste des CIDRs des réseaux privés du spoke (pour les routes hub → spoke)"
  type        = list(string)
}

variable "tags" {
  description = "Tags communs"
  type        = list(string)
  default     = []
}
