resource "octopusdeploy_variable" "this" {
  for_each = var.project_variables

  space_id = local.space_id
  name     = each.value.name
  owner_id = octopusdeploy_project.this[each.value.project_key].id

  type            = each.value.is_sensitive ? "Sensitive" : "String"
  is_sensitive    = each.value.is_sensitive
  value           = each.value.is_sensitive ? null : var.variable_values[each.key]
  sensitive_value = each.value.is_sensitive ? var.variable_values[each.key] : null

  dynamic "scope" {
    for_each = length(each.value.environment_keys) == 0 ? [] : [each.value.environment_keys]

    content {
      environments = [
        for key in scope.value : octopusdeploy_environment.this[key].id
      ]
    }
  }
}
