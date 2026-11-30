resource "octopusdeploy_git_credential" "this" {
  for_each = var.git_credentials

  space_id    = local.space_id
  name        = each.value.name
  description = each.value.description
  type        = "UsernamePassword"

  username = each.value.username
  password = var.git_credential_passwords[each.key]
}
