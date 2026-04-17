output "hub" {
  description = "Infos du hub : project, VPC, réseaux, groupes IAM"
  value = {
    project_id           = module.iam_hub.project_id
    project_name         = module.iam_hub.project_name
    vpc_id               = module.hub.vpc_id
    private_network_ids  = module.hub.private_network_ids
    private_network_cidr = module.hub.private_network_cidrs
    iam_group_ids        = module.iam_hub.group_ids
  }
}

output "spokes" {
  description = "Infos par spoke : project, VPC, réseaux, groupes IAM"
  value = {
    for name in keys(local.spokes) : name => {
      project_id           = module.iam_spokes[name].project_id
      project_name         = module.iam_spokes[name].project_name
      vpc_id               = module.spokes[name].vpc_id
      private_network_ids  = module.spokes[name].private_network_ids
      private_network_cidr = module.spokes[name].private_network_cidrs
      iam_group_ids        = module.iam_spokes[name].group_ids
    }
  }
}

output "peering_connector_ids" {
  description = "IDs des connecteurs de peering par spoke"
  value = {
    for name, mod in module.peerings : name => {
      hub_side   = mod.hub_connector_id
      spoke_side = mod.spoke_connector_id
    }
  }
}
