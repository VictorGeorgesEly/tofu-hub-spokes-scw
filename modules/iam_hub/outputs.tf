output "project_id" {
  description = "ID du project Scaleway du hub"
  value       = scaleway_account_project.hub.id
}

output "project_name" {
  description = "Nom du project Scaleway du hub"
  value       = scaleway_account_project.hub.name
}

output "group_ids" {
  description = "Map <group.name> → ID du groupe IAM Scaleway"
  value       = { for k, g in scaleway_iam_group.this : k => g.id }
}
