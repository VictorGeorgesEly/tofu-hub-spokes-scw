output "vpc_id" {
  description = "ID du VPC hub"
  value       = scaleway_vpc.hub.id
}

output "private_network_ids" {
  description = "Map nom → ID des réseaux privés du hub"
  value       = { for k, v in scaleway_vpc_private_network.this : k => v.id }
}

output "private_network_cidrs" {
  description = "Map nom → CIDR des réseaux privés du hub"
  value       = { for k, v in var.private_networks : k => v.cidr }
}

output "gateway_id" {
  description = "ID de la Public Gateway du hub"
  value       = scaleway_vpc_public_gateway.this.id
}
