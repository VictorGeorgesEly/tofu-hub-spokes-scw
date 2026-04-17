variable "env" {
  description = "Nom de l'environnement (recette, integration, preprod, prod)"
  type        = string
}

variable "project_id" {
  description = "ID du project Scaleway du hub (créé par le module iam_hub)"
  type        = string
}

variable "region" {
  description = "Région Scaleway (ex: fr-par)"
  type        = string
  default     = "fr-par"
}

variable "zone" {
  description = "Zone pour les ressources zonales (ex: fr-par-1)"
  type        = string
  default     = "fr-par-1"
}

variable "private_networks" {
  description = "Map des réseaux privés du hub. Clé = nom, valeur = CIDR + flag gateway."
  type = map(object({
    cidr           = string
    attach_gateway = optional(bool, false)
  }))
  default = {}
}

variable "gateway_type" {
  description = "Type de la Public Gateway Scaleway (VPC-GW-S/M/L)"
  type        = string
  default     = "VPC-GW-S"
}

variable "tags" {
  description = "Tags communs"
  type        = list(string)
  default     = []
}
