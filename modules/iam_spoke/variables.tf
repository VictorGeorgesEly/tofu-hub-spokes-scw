variable "env" {
  description = "Nom de l'environnement"
  type        = string
}

variable "name" {
  description = "Nom fonctionnel du spoke"
  type        = string
}

variable "organization_id" {
  description = "ID de l'organisation Scaleway cible"
  type        = string
}

variable "groups" {
  description = <<-EOT
    Liste des groupes IAM du spoke. Chaque groupe déclare ses propres
    permission_set_names Scaleway, scoped sur le project_id du spoke.
    Nom final sur Scaleway : "<env>-spoke-<spoke_name>-<name>".
  EOT
  type = list(object({
    name                 = string
    description          = optional(string, "")
    permission_set_names = list(string)
    user_emails          = optional(list(string), [])
    application_ids      = optional(list(string), [])
  }))
  default = []

  validation {
    condition     = length(var.groups) == length(distinct([for g in var.groups : g.name]))
    error_message = "Les noms de groupes d'un même spoke doivent être uniques."
  }
}

variable "tags" {
  description = "Tags communs"
  type        = list(string)
  default     = []
}
