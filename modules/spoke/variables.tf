variable "env" {
  description = "Nom de l'environnement"
  type        = string
}

variable "name" {
  description = "Nom fonctionnel du spoke (ex: app, data, infra)"
  type        = string
}

variable "project_id" {
  description = "ID du project Scaleway du spoke (créé par le module iam_spoke)"
  type        = string
}

variable "region" {
  description = "Région Scaleway"
  type        = string
  default     = "fr-par"
}

variable "private_networks" {
  description = "Map des réseaux privés du spoke"
  type = map(object({
    cidr = string
  }))
}

variable "tags" {
  description = "Tags communs"
  type        = list(string)
  default     = []
}
