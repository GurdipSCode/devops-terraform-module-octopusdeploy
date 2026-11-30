resource "octopusdeploy_nuget_feed" "this" {
  for_each = var.nuget_feeds

  space_id = local.space_id
  name     = each.value.name
  feed_uri = each.value.feed_uri
  username = each.value.username
  password = lookup(var.nuget_feed_passwords, each.key, null)

  download_attempts              = each.value.download_attempts
  download_retry_backoff_seconds = each.value.download_retry_backoff_seconds
}

resource "octopusdeploy_docker_container_registry" "this" {
  for_each = var.docker_feeds

  space_id = local.space_id
  name     = each.value.name
  feed_uri = each.value.feed_uri
  username = each.value.username
  password = lookup(var.docker_feed_passwords, each.key, null)

  download_attempts              = each.value.download_attempts
  download_retry_backoff_seconds = each.value.download_retry_backoff_seconds
}

resource "octopusdeploy_azure_container_registry" "this" {
  for_each = var.acr_feeds

  space_id = local.space_id
  name     = each.value.name
  feed_uri = each.value.feed_uri
  username = each.value.username
  password = lookup(var.acr_feed_passwords, each.key, null)

  download_attempts              = each.value.download_attempts
  download_retry_backoff_seconds = each.value.download_retry_backoff_seconds
}

resource "octopusdeploy_maven_feed" "this" {
  for_each = var.maven_feeds

  space_id = local.space_id
  name     = each.value.name
  feed_uri = each.value.feed_uri
  username = each.value.username
  password = lookup(var.maven_feed_passwords, each.key, null)
}

resource "octopusdeploy_helm_feed" "this" {
  for_each = var.helm_feeds

  space_id = local.space_id
  name     = each.value.name
  feed_uri = each.value.feed_uri
  username = each.value.username
  password = lookup(var.helm_feed_passwords, each.key, null)
}

resource "octopusdeploy_github_repository_feed" "this" {
  for_each = var.github_feeds

  space_id = local.space_id
  name     = each.value.name
  feed_uri = each.value.feed_uri
  username = each.value.username
  password = lookup(var.github_feed_passwords, each.key, null)
}
