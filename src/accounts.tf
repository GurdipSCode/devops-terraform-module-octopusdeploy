resource "octopusdeploy_aws_account" "this" {
  for_each = var.aws_accounts

  space_id    = local.space_id
  name        = each.value.name
  description = each.value.description
  access_key  = each.value.access_key
  secret_key  = var.aws_account_secrets[each.key]
  region      = each.value.region
}

resource "octopusdeploy_azure_service_principal" "this" {
  for_each = var.azure_accounts

  space_id        = local.space_id
  name            = each.value.name
  description     = each.value.description
  application_id  = each.value.application_id
  subscription_id = each.value.subscription_id
  tenant_id       = each.value.tenant_id
  password        = var.azure_account_secrets[each.key]
}

resource "octopusdeploy_azure_openid_connect" "this" {
  for_each = var.azure_oidc_accounts

  space_id               = local.space_id
  name                   = each.value.name
  description            = each.value.description
  application_id         = each.value.application_id
  subscription_id        = each.value.subscription_id
  tenant_id              = each.value.tenant_id
  audience               = each.value.audience
  execution_subject_keys = each.value.execution_subject_keys
}

resource "octopusdeploy_username_password_account" "this" {
  for_each = var.username_password_accounts

  space_id    = local.space_id
  name        = each.value.name
  description = each.value.description
  username    = each.value.username
  password    = var.account_passwords[each.key]
}

resource "octopusdeploy_token_account" "this" {
  for_each = var.token_accounts

  space_id    = local.space_id
  name        = each.value.name
  description = each.value.description
  token       = var.account_tokens[each.key]
}
