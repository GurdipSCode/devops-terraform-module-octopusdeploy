resource "octopusdeploy_project_group" "this" {
  for_each = var.project_groups

  space_id    = local.space_id
  name        = each.value.name
  description = each.value.description
}
