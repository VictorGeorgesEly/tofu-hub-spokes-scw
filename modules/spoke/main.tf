resource "scaleway_vpc" "this" {
  name       = "${var.env}-spoke-${var.name}"
  region     = var.region
  project_id = var.project_id

  tags = concat(var.tags, ["spoke", "spoke:${var.name}", "env:${var.env}"])
}

resource "scaleway_vpc_private_network" "this" {
  for_each = var.private_networks

  name       = "${var.env}-spoke-${var.name}-${each.key}"
  vpc_id     = scaleway_vpc.this.id
  region     = var.region
  project_id = var.project_id

  ipv4_subnet {
    subnet = each.value.cidr
  }

  tags = concat(var.tags, ["spoke", "spoke:${var.name}", "env:${var.env}", "subnet:${each.key}"])
}
