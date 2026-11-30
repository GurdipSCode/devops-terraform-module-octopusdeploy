resource "octopusdeploy_space" "this" {
  count = var.space == null ? 0 : 1

  name                        = var.space.name
  description                 = var.space.description
  space_managers_team_members = var.space.manager_user_ids
  space_managers_teams        = var.space.manager_team_ids
}
