output "vpc_id" {
  description = "ID du VPC spoke"
  value       = scaleway_vpc.this.id
}

output "private_network_ids" {
  description = "Map nom → ID des réseaux privés du spoke"
  value       = { for k, v in scaleway_vpc_private_network.this : k => v.id }
}

output "private_network_cidrs" {
  description = "Map nom → CIDR des réseaux privés du spoke"
  value       = { for k, v in var.private_networks : k => v.cidr }
}
