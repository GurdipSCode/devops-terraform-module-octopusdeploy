# -----------------------------------------------------------------------------
# Spaces
# -----------------------------------------------------------------------------

variable "space_id" {
  description = "ID of an existing Octopus Deploy space."
  type        = string
  default     = null
}

variable "space" {
  description = "Configuration for creating a new Octopus Deploy space."

  type = object({
    name             = string
    description      = optional(string, "")
    manager_user_ids = optional(list(string), [])
    manager_team_ids = optional(list(string), [])
  })

  default = null
}

# -----------------------------------------------------------------------------
# Environments
# -----------------------------------------------------------------------------

variable "environments" {
  description = "Map of Octopus Deploy environments."

  type = map(object({
    name               = string
    description        = optional(string, "")
    use_guided_failure = optional(bool, false)
  }))

  default = {}
}

# -----------------------------------------------------------------------------
# Project Groups
# -----------------------------------------------------------------------------

variable "project_groups" {
  description = "Map of Octopus Deploy project groups."

  type = map(object({
    name        = string
    description = optional(string, "")
  }))

  default = {}
}

# -----------------------------------------------------------------------------
# Lifecycles
# -----------------------------------------------------------------------------

variable "lifecycles" {
  description = "Map of deployment lifecycles and their phases."

  type = map(object({
    name        = string
    description = optional(string, "")

    phases = optional(list(object({
      name                                  = string
      environment_keys                      = list(string)
      automatic_environment_keys            = optional(list(string), [])
      minimum_environments_before_promotion = optional(number, 0)
      is_optional_phase                     = optional(bool, false)
    })), [])
  }))

  default = {}
}

# -----------------------------------------------------------------------------
# Library Variable Sets
# -----------------------------------------------------------------------------

variable "library_variable_sets" {
  description = "Map of shared library variable sets."

  type = map(object({
    name        = string
    description = optional(string, "")
  }))

  default = {}
}

# -----------------------------------------------------------------------------
# Projects
# -----------------------------------------------------------------------------

variable "projects" {
  description = "Map of Octopus Deploy projects."

  type = map(object({
    name                              = string
    description                       = optional(string, "")
    project_group_key                 = string
    lifecycle_key                     = string
    library_variable_set_keys         = optional(set(string), [])
    is_disabled                       = optional(bool, false)
    tenanted_deployment_participation = optional(string, "Untenanted")
  }))

  default = {}
}

# -----------------------------------------------------------------------------
# Channels
# -----------------------------------------------------------------------------

variable "channels" {
  description = "Map of project deployment channels."

  type = map(object({
    name          = string
    description   = optional(string, "")
    project_key   = string
    lifecycle_key = optional(string)
  }))

  default = {}
}

# -----------------------------------------------------------------------------
# Tenants
# -----------------------------------------------------------------------------

variable "tenants" {
  description = "Map of Octopus Deploy tenants."

  type = map(object({
    name        = string
    description = optional(string, "")
    tenant_tags = optional(set(string), [])
  }))

  default = {}
}

# -----------------------------------------------------------------------------
# Project Variables
# -----------------------------------------------------------------------------

variable "project_variables" {
  description = "Map of project variable definitions."

  type = map(object({
    name             = string
    project_key      = string
    environment_keys = optional(set(string), [])
    is_sensitive     = optional(bool, false)
  }))

  default = {}
}

variable "variable_values" {
  description = "Values associated with project variable definitions."
  type        = map(string)
  sensitive   = true
  default     = {}
}

# -----------------------------------------------------------------------------
# Tag Sets
# -----------------------------------------------------------------------------

variable "tag_sets" {
  description = "Map of tenant tag sets and their associated tags."

  type = map(object({
    name        = string
    description = optional(string, "")
    sort_order  = optional(number, 0)

    tags = optional(list(object({
      name        = string
      description = optional(string, "")
      color       = optional(string, "#3498DB")
      sort_order  = optional(number, 0)
    })), [])
  }))

  default = {}
}

# -----------------------------------------------------------------------------
# Git Credentials
# -----------------------------------------------------------------------------

variable "git_credentials" {
  description = "Map of Git credentials for repository authentication."

  type = map(object({
    name        = string
    description = optional(string, "")
    username    = string
  }))

  default = {}
}

variable "git_credential_passwords" {
  description = "Passwords or personal access tokens for Git credentials."
  type        = map(string)
  sensitive   = true
  default     = {}
}

# -----------------------------------------------------------------------------
# Runbooks
# -----------------------------------------------------------------------------

variable "runbooks" {
  description = "Map of Octopus Deploy runbooks."

  type = map(object({
    name                        = string
    description                 = optional(string, "")
    project_key                 = string
    environment_scope           = optional(string, "All")
    environment_keys            = optional(list(string), [])
    multi_tenancy_mode          = optional(string, "Untenanted")
    default_guided_failure_mode = optional(string, "EnvironmentDefault")
    force_package_download      = optional(bool, false)
  }))

  default = {}
}

# -----------------------------------------------------------------------------
# Accounts - AWS
# -----------------------------------------------------------------------------

variable "aws_accounts" {
  description = "Map of AWS accounts."

  type = map(object({
    name        = string
    description = optional(string, "")
    access_key  = string
    region      = optional(string, "eu-west-2")
  }))

  default = {}
}

variable "aws_account_secrets" {
  description = "AWS secret access keys."
  type        = map(string)
  sensitive   = true
  default     = {}
}

# -----------------------------------------------------------------------------
# Accounts - Azure Service Principal
# -----------------------------------------------------------------------------

variable "azure_accounts" {
  description = "Map of Azure service principal accounts."

  type = map(object({
    name            = string
    description     = optional(string, "")
    application_id  = string
    subscription_id = string
    tenant_id       = string
  }))

  default = {}
}

variable "azure_account_secrets" {
  description = "Azure service principal client secrets."
  type        = map(string)
  sensitive   = true
  default     = {}
}

# -----------------------------------------------------------------------------
# Accounts - Azure OpenID Connect
# -----------------------------------------------------------------------------

variable "azure_oidc_accounts" {
  description = "Map of Azure federated identity accounts."

  type = map(object({
    name                   = string
    description            = optional(string, "")
    application_id         = string
    subscription_id        = string
    tenant_id              = string
    audience               = optional(string, "api://AzureADTokenExchange")
    execution_subject_keys = optional(list(string), ["space", "project"])
  }))

  default = {}
}

# -----------------------------------------------------------------------------
# Accounts - Username and Password
# -----------------------------------------------------------------------------

variable "username_password_accounts" {
  description = "Map of username and password accounts."

  type = map(object({
    name        = string
    description = optional(string, "")
    username    = string
  }))

  default = {}
}

variable "account_passwords" {
  description = "Passwords for username and password accounts."
  type        = map(string)
  sensitive   = true
  default     = {}
}

# -----------------------------------------------------------------------------
# Accounts - Token
# -----------------------------------------------------------------------------

variable "token_accounts" {
  description = "Map of token-based accounts."

  type = map(object({
    name        = string
    description = optional(string, "")
  }))

  default = {}
}

variable "account_tokens" {
  description = "Tokens for token-based accounts."
  type        = map(string)
  sensitive   = true
  default     = {}
}

# -----------------------------------------------------------------------------
# Feeds - NuGet
# -----------------------------------------------------------------------------

variable "nuget_feeds" {
  description = "Map of NuGet package feeds."

  type = map(object({
    name                           = string
    feed_uri                       = string
    username                       = optional(string)
    download_attempts              = optional(number, 3)
    download_retry_backoff_seconds = optional(number, 15)
  }))

  default = {}
}

variable "nuget_feed_passwords" {
  description = "Authentication credentials for NuGet feeds."
  type        = map(string)
  sensitive   = true
  default     = {}
}

# -----------------------------------------------------------------------------
# Feeds - Docker
# -----------------------------------------------------------------------------

variable "docker_feeds" {
  description = "Map of Docker container registry feeds."

  type = map(object({
    name                           = string
    feed_uri                       = string
    username                       = optional(string)
    download_attempts              = optional(number, 3)
    download_retry_backoff_seconds = optional(number, 15)
  }))

  default = {}
}

variable "docker_feed_passwords" {
  description = "Authentication credentials for Docker registries."
  type        = map(string)
  sensitive   = true
  default     = {}
}

# -----------------------------------------------------------------------------
# Feeds - Azure Container Registry
# -----------------------------------------------------------------------------

variable "acr_feeds" {
  description = "Map of Azure Container Registry feeds."

  type = map(object({
    name                           = string
    feed_uri                       = string
    username                       = optional(string)
    download_attempts              = optional(number, 3)
    download_retry_backoff_seconds = optional(number, 15)
  }))

  default = {}
}

variable "acr_feed_passwords" {
  description = "Authentication credentials for Azure Container Registries."
  type        = map(string)
  sensitive   = true
  default     = {}
}

# -----------------------------------------------------------------------------
# Feeds - Maven
# -----------------------------------------------------------------------------

variable "maven_feeds" {
  description = "Map of Maven package feeds."

  type = map(object({
    name     = string
    feed_uri = string
    username = optional(string)
  }))

  default = {}
}

variable "maven_feed_passwords" {
  description = "Authentication credentials for Maven feeds."
  type        = map(string)
  sensitive   = true
  default     = {}
}

# -----------------------------------------------------------------------------
# Feeds - Helm
# -----------------------------------------------------------------------------

variable "helm_feeds" {
  description = "Map of Helm chart feeds."

  type = map(object({
    name     = string
    feed_uri = string
    username = optional(string)
  }))

  default = {}
}

variable "helm_feed_passwords" {
  description = "Authentication credentials for Helm repositories."
  type        = map(string)
  sensitive   = true
  default     = {}
}

# -----------------------------------------------------------------------------
# Feeds - GitHub
# -----------------------------------------------------------------------------

variable "github_feeds" {
  description = "Map of GitHub repository feeds."

  type = map(object({
    name     = string
    feed_uri = optional(string, "https://api.github.com")
    username = optional(string)
  }))

  default = {}
}

variable "github_feed_passwords" {
  description = "Authentication credentials for GitHub repository feeds."
  type        = map(string)
  sensitive   = true
  default     = {}
}

# -----------------------------------------------------------------------------
# Worker Pools - Static
# -----------------------------------------------------------------------------

variable "static_worker_pools" {
  description = "Map of static worker pools."

  type = map(object({
    name        = string
    description = optional(string, "")
    is_default  = optional(bool, false)
    sort_order  = optional(number, 0)
  }))

  default = {}
}

# -----------------------------------------------------------------------------
# Worker Pools - Dynamic
# -----------------------------------------------------------------------------

variable "dynamic_worker_pools" {
  description = "Map of dynamic worker pools."

  type = map(object({
    name        = string
    description = optional(string, "")
    is_default  = optional(bool, false)
    sort_order  = optional(number, 0)
    worker_type = string
  }))

  default = {}
}

# -----------------------------------------------------------------------------
# Machine Policies
# -----------------------------------------------------------------------------

variable "machine_policies" {
  description = "Map of machine policies for deployment targets and workers."

  type = map(object({
    name                                    = string
    description                             = optional(string, "")
    connection_connect_timeout_seconds      = optional(number, 60)
    connection_retry_count_limit            = optional(number, 5)
    connection_retry_sleep_interval_seconds = optional(number, 5)
    connection_retry_time_limit_seconds     = optional(number, 120)
    polling_request_queue_timeout_seconds   = optional(number, 120)

    connectivity_policy = optional(object({
      behavior = string
    }))

    cleanup_policy = optional(object({
      behavior        = string
      elapsed_seconds = optional(number, 604800)
    }))

    health_check_policy = optional(object({
      type                = string
      interval_seconds    = optional(number, 300)
      bash_run_type       = optional(string, "InheritFromDefault")
      bash_script         = optional(string)
      powershell_run_type = optional(string, "InheritFromDefault")
      powershell_script   = optional(string)
    }))

    update_policy = optional(object({
      calamari_update_behavior         = optional(string, "UpdateOnDeployment")
      tentacle_update_behavior         = optional(string, "NeverUpdate")
      kubernetes_agent_update_behavior = optional(string, "NeverUpdate")
    }))
  }))

  default = {}
}
