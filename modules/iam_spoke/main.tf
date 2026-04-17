resource "scaleway_account_project" "spoke" {
  name            = "${var.env}-spoke-${var.name}"
  description     = "Spoke project '${var.name}' for ${var.env} environment"
  organization_id = var.organization_id
}

locals {
  groups     = { for g in var.groups : g.name => g }
  all_emails = toset(flatten([for g in var.groups : g.user_emails]))
}

data "scaleway_iam_user" "users" {
  for_each = local.all_emails

  email           = each.value
  organization_id = var.organization_id
}

resource "scaleway_iam_group" "this" {
  for_each = local.groups

  name            = "${var.env}-spoke-${var.name}-${each.value.name}"
  description     = coalesce(each.value.description, "[${var.env}] spoke '${var.name}' group '${each.value.name}'")
  organization_id = var.organization_id

  user_ids        = [for email in each.value.user_emails : data.scaleway_iam_user.users[email].id]
  application_ids = each.value.application_ids

  tags = concat(var.tags, ["spoke", "spoke:${var.name}", "env:${var.env}", "group:${each.value.name}"])
}

resource "scaleway_iam_policy" "this" {
  for_each = local.groups

  name            = "${var.env}-spoke-${var.name}-${each.value.name}-policy"
  description     = "[${var.env}] policy on spoke '${var.name}' for group '${each.value.name}'"
  organization_id = var.organization_id
  group_id        = scaleway_iam_group.this[each.key].id

  rule {
    project_ids          = [scaleway_account_project.spoke.id]
    permission_set_names = each.value.permission_set_names
  }

  tags = concat(var.tags, ["spoke", "spoke:${var.name}", "env:${var.env}", "group:${each.value.name}"])
}
