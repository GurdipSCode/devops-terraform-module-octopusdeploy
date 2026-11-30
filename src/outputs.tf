# -----------------------------------------------------------------------------
# Spaces
# -----------------------------------------------------------------------------

output "space_id" {
  description = "ID of the Octopus Deploy space."
  value       = local.space_id
}

# -----------------------------------------------------------------------------
# Environments
# -----------------------------------------------------------------------------

output "environments_ids" {
  description = "Map of environment keys to environment IDs."

  value = {
    for key, resource in octopusdeploy_environment.this :
    key => resource.id
  }
}

# -----------------------------------------------------------------------------
# Project Groups
# -----------------------------------------------------------------------------

output "project_groups_ids" {
  description = "Map of project group keys to project group IDs."

  value = {
    for key, resource in octopusdeploy_project_group.this :
    key => resource.id
  }
}

output "project_group_ids" {
  description = "Map of project group keys to project group IDs."

  value = {
    for key, resource in octopusdeploy_project_group.this :
    key => resource.id
  }
}

# -----------------------------------------------------------------------------
# Lifecycles
# -----------------------------------------------------------------------------

output "lifecycles_ids" {
  description = "Map of lifecycle keys to lifecycle IDs."

  value = {
    for key, resource in octopusdeploy_lifecycle.this :
    key => resource.id
  }
}

# -----------------------------------------------------------------------------
# Library Variable Sets
# -----------------------------------------------------------------------------

output "library_variable_sets_ids" {
  description = "Map of library variable set keys to IDs."

  value = {
    for key, resource in octopusdeploy_library_variable_set.this :
    key => resource.id
  }
}

# -----------------------------------------------------------------------------
# Projects
# -----------------------------------------------------------------------------

output "projects_ids" {
  description = "Map of project keys to project IDs."

  value = {
    for key, resource in octopusdeploy_project.this :
    key => resource.id
  }
}

# -----------------------------------------------------------------------------
# Channels
# -----------------------------------------------------------------------------

output "channels_ids" {
  description = "Map of channel keys to channel IDs."

  value = {
    for key, resource in octopusdeploy_channel.this :
    key => resource.id
  }
}

# -----------------------------------------------------------------------------
# Tenants
# -----------------------------------------------------------------------------

output "tenants_ids" {
  description = "Map of tenant keys to tenant IDs."

  value = {
    for key, resource in octopusdeploy_tenant.this :
    key => resource.id
  }
}

# -----------------------------------------------------------------------------
# Project Variables
# -----------------------------------------------------------------------------

output "project_variables_ids" {
  description = "Map of project variable keys to variable IDs."

  value = {
    for key, resource in octopusdeploy_variable.this :
    key => resource.id
  }
}

# -----------------------------------------------------------------------------
# Tag Sets
# -----------------------------------------------------------------------------

output "tag_set_ids" {
  description = "Map of tag set keys to tag set IDs."

  value = {
    for key, resource in octopusdeploy_tag_set.this :
    key => resource.id
  }
}

# -----------------------------------------------------------------------------
# Git Credentials
# -----------------------------------------------------------------------------

output "git_credential_ids" {
  description = "Map of Git credential keys to credential IDs."

  value = {
    for key, resource in octopusdeploy_git_credential.this :
    key => resource.id
  }
}

# -----------------------------------------------------------------------------
# Runbooks
# -----------------------------------------------------------------------------

output "runbook_ids" {
  description = "Map of runbook keys to runbook IDs."

  value = {
    for key, resource in octopusdeploy_runbook.this :
    key => resource.id
  }
}

# -----------------------------------------------------------------------------
# Accounts
# -----------------------------------------------------------------------------

output "account_ids" {
  description = "Map of account IDs grouped by account type."

  value = {
    aws = {
      for key, resource in octopusdeploy_aws_account.this :
      key => resource.id
    }

    azure = {
      for key, resource in octopusdeploy_azure_service_principal.this :
      key => resource.id
    }

    azure_oidc = {
      for key, resource in octopusdeploy_azure_openid_connect.this :
      key => resource.id
    }

    username_password = {
      for key, resource in octopusdeploy_username_password_account.this :
      key => resource.id
    }

    token = {
      for key, resource in octopusdeploy_token_account.this :
      key => resource.id
    }
  }
}

# -----------------------------------------------------------------------------
# Feeds
# -----------------------------------------------------------------------------

output "feed_ids" {
  description = "Map of package feed IDs grouped by feed type."

  value = {
    nuget = {
      for key, resource in octopusdeploy_nuget_feed.this :
      key => resource.id
    }

    docker = {
      for key, resource in octopusdeploy_docker_container_registry.this :
      key => resource.id
    }

    acr = {
      for key, resource in octopusdeploy_azure_container_registry.this :
      key => resource.id
    }

    maven = {
      for key, resource in octopusdeploy_maven_feed.this :
      key => resource.id
    }

    helm = {
      for key, resource in octopusdeploy_helm_feed.this :
      key => resource.id
    }

    github = {
      for key, resource in octopusdeploy_github_repository_feed.this :
      key => resource.id
    }
  }
}

# -----------------------------------------------------------------------------
# Worker Pools
# -----------------------------------------------------------------------------

output "worker_pool_ids" {
  description = "Map of worker pool IDs grouped by worker pool type."

  value = {
    static = {
      for key, resource in octopusdeploy_static_worker_pool.this :
      key => resource.id
    }

    dynamic = {
      for key, resource in octopusdeploy_dynamic_worker_pool.this :
      key => resource.id
    }
  }
}

# -----------------------------------------------------------------------------
# Machine Policies
# -----------------------------------------------------------------------------

output "machine_policy_ids" {
  description = "Map of machine policy keys to machine policy IDs."

  value = {
    for key, resource in octopusdeploy_machine_policy.this :
    key => resource.id
  }
}
