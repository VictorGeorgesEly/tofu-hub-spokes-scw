output "hub_connector_id" {
  description = "ID du connecteur de peering côté hub"
  value       = scaleway_vpc_peering_connector.hub_side.id
}

output "spoke_connector_id" {
  description = "ID du connecteur de peering côté spoke"
  value       = scaleway_vpc_peering_connector.spoke_side.id
}
