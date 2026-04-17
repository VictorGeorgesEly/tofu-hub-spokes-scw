variable "env" {
  description = "Environnement cible. Doit correspondre à un dossier config/<env>/."
  type        = string

  validation {
    condition     = contains(["recette", "integration", "preprod", "prod"], var.env)
    error_message = "env doit être l'un de : recette, integration, preprod, prod."
  }
}
