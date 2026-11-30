resource "octopusdeploy_static_worker_pool" "this" {
  for_each = var.static_worker_pools

  space_id    = local.space_id
  name        = each.value.name
  description = each.value.description
  is_default  = each.value.is_default
  sort_order  = each.value.sort_order
}

resource "octopusdeploy_dynamic_worker_pool" "this" {
  for_each = var.dynamic_worker_pools

  space_id    = local.space_id
  name        = each.value.name
  description = each.value.description
  is_default  = each.value.is_default
  sort_order  = each.value.sort_order
  worker_type = each.value.worker_type
}
