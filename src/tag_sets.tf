resource "octopusdeploy_tag_set" "this" {
  for_each = var.tag_sets

  space_id    = local.space_id
  name        = each.value.name
  description = each.value.description
  sort_order  = each.value.sort_order

  dynamic "tag" {
    for_each = each.value.tags

    content {
      name        = tag.value.name
      description = tag.value.description
      color       = tag.value.color
      sort_order  = tag.value.sort_order
    }
  }
}
