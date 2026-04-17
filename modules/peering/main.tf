resource "scaleway_vpc_peering_connector" "hub_side" {
  local_vpc_id  = var.hub_vpc_id
  remote_vpc_id = var.spoke_vpc_id
  project_id    = var.hub_project_id
}

resource "scaleway_vpc_peering_connector" "spoke_side" {
  local_vpc_id  = var.spoke_vpc_id
  remote_vpc_id = var.hub_vpc_id
  project_id    = var.spoke_project_id
}

resource "scaleway_vpc_route" "hub_to_spoke" {
  for_each = toset(var.spoke_cidrs)

  vpc_id      = var.hub_vpc_id
  description = "[${var.env}] hub → spoke-${var.spoke_name} (${each.value})"
  destination = each.value

  nexthop_vpc_peering_connector_id = scaleway_vpc_peering_connector.hub_side.id

  depends_on = [
    scaleway_vpc_peering_connector.hub_side,
    scaleway_vpc_peering_connector.spoke_side,
  ]
}

resource "scaleway_vpc_route" "spoke_to_hub" {
  for_each = toset(var.hub_cidrs)

  vpc_id      = var.spoke_vpc_id
  description = "[${var.env}] spoke-${var.spoke_name} → hub (${each.value})"
  destination = each.value

  nexthop_vpc_peering_connector_id = scaleway_vpc_peering_connector.spoke_side.id

  depends_on = [
    scaleway_vpc_peering_connector.hub_side,
    scaleway_vpc_peering_connector.spoke_side,
  ]
}
