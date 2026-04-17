resource "scaleway_vpc" "hub" {
  name       = "${var.env}-hub"
  region     = var.region
  project_id = var.project_id

  tags = concat(var.tags, ["hub", "env:${var.env}"])
}

resource "scaleway_vpc_private_network" "this" {
  for_each = var.private_networks

  name       = "${var.env}-hub-${each.key}"
  vpc_id     = scaleway_vpc.hub.id
  region     = var.region
  project_id = var.project_id

  ipv4_subnet {
    subnet = each.value.cidr
  }

  tags = concat(var.tags, ["hub", "env:${var.env}", "subnet:${each.key}"])
}

resource "scaleway_vpc_public_gateway" "this" {
  name       = "${var.env}-hub-gw"
  type       = var.gateway_type
  zone       = var.zone
  project_id = var.project_id

  tags = concat(var.tags, ["hub", "env:${var.env}"])
}

resource "scaleway_vpc_gateway_network" "this" {
  for_each = {
    for k, v in var.private_networks : k => v
    if v.attach_gateway
  }

  gateway_id         = scaleway_vpc_public_gateway.this.id
  private_network_id = scaleway_vpc_private_network.this[each.key].id
  enable_masquerade  = true

  ipam_config {
    push_default_route = true
  }
}
