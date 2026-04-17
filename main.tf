locals {
  config_dir = "${path.root}/config/${var.env}"

  hub_config      = yamldecode(file("${local.config_dir}/hub.yaml"))
  region          = try(local.hub_config.region, "fr-par")
  zone            = try(local.hub_config.zone, "fr-par-1")
  organization_id = local.hub_config.organization_id
  common_tags     = concat(try(local.hub_config.tags, []), ["env:${var.env}"])

  spoke_files = fileset("${local.config_dir}/spokes", "*.yaml")
  spoke_list  = [for f in local.spoke_files : yamldecode(file("${local.config_dir}/spokes/${f}"))]
  spokes      = { for s in local.spoke_list : s.name => s }
}

module "iam_hub" {
  source = "./modules/iam_hub"

  env             = var.env
  organization_id = local.organization_id

  groups = try(local.hub_config.iam.groups, [])

  tags = local.common_tags
}

module "hub" {
  source = "./modules/hub"

  env              = var.env
  region           = local.region
  zone             = local.zone
  project_id       = module.iam_hub.project_id
  private_networks = local.hub_config.private_networks
  gateway_type     = try(local.hub_config.gateway_type, "VPC-GW-S")
  tags             = local.common_tags
}

module "iam_spokes" {
  source   = "./modules/iam_spoke"
  for_each = local.spokes

  env             = var.env
  name            = each.key
  organization_id = local.organization_id

  groups = try(each.value.iam.groups, [])

  tags = local.common_tags
}

module "spokes" {
  source   = "./modules/spoke"
  for_each = local.spokes

  env              = var.env
  name             = each.key
  region           = local.region
  project_id       = module.iam_spokes[each.key].project_id
  private_networks = each.value.private_networks
  tags             = local.common_tags
}

module "peerings" {
  source   = "./modules/peering"
  for_each = local.spokes

  env              = var.env
  spoke_name       = each.key
  hub_vpc_id       = module.hub.vpc_id
  hub_project_id   = module.iam_hub.project_id
  hub_cidrs        = values(module.hub.private_network_cidrs)
  spoke_vpc_id     = module.spokes[each.key].vpc_id
  spoke_project_id = module.iam_spokes[each.key].project_id
  spoke_cidrs      = values(module.spokes[each.key].private_network_cidrs)
  tags             = local.common_tags
}
