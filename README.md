
# 🐙 devops-terraform-module-octopusdeploy

A reusable, modular Terraform module for provisioning and managing Octopus Deploy resources using Infrastructure as Code (IaC).

![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.3-844FBA?logo=terraform&logoColor=white)
![Octopus Deploy](https://img.shields.io/badge/Octopus%20Deploy-Infrastructure%20as%20Code-2F93E0?logo=octopusdeploy&logoColor=white)
![HCL](https://img.shields.io/badge/Language-HCL-844FBA)
![IaC](https://img.shields.io/badge/Infrastructure-as%20Code-blue)

---

## 📖 Overview

This module provides a declarative approach to managing Octopus Deploy
configuration across multiple environments, projects and deployment teams.

The module is designed to support:

- Infrastructure as Code (IaC)
- GitOps workflows
- CI/CD automation
- Environment standardisation
- Centralised deployment configuration
- Secure credential management
- Multi-tenant deployments
- Platform engineering and self-service provisioning

---

## ✨ Features

| Feature | Description |
|---|---|
| 🏢 Spaces | Create and manage isolated Octopus Deploy spaces |
| 🌍 Environments | Configure deployment environments |
| 📁 Project Groups | Organise deployment projects |
| 🚀 Projects | Provision application deployment projects |
| 🔄 Lifecycles | Define deployment promotion strategies |
| 🏷️ Channels | Manage release channels |
| 📚 Library Variable Sets | Centralise reusable variable sets |
| ⚙️ Project Variables | Manage scoped and sensitive variables |
| 👥 Tenants | Provision deployment tenants |
| 🏷️ Tag Sets | Classify and organise tenants |
| 🔑 Git Credentials | Configure repository authentication |
| 📋 Runbooks | Provision operational runbook definitions |
| 🔐 Accounts | Manage cloud and authentication accounts |
| 📦 Feeds | Configure external package repositories |
| 👷 Worker Pools | Manage static and dynamic worker pools |
| 🛡️ Machine Policies | Configure machine health and connectivity policies |

---

## 📂 Repository Structure

```text
terraform-octopusdeploy/
├── accounts.tf
├── channels.tf
├── environments.tf
├── feeds.tf
├── git_credentials.tf
├── library_variable_sets.tf
├── lifecycles.tf
├── locals.tf
├── machine_policies.tf
├── outputs.tf
├── project_groups.tf
├── projects.tf
├── runbooks.tf
├── spaces.tf
├── tag_sets.tf
├── tenants.tf
├── variables.tf
├── variables_project.tf
├── versions.tf
├── worker_pools.tf
├── README.md
├── .gitignore
└── examples/
    └── complete/
        ├── main.tf
        ├── providers.tf
        └── versions.tf
```

---

## 📋 Requirements

| Requirement | Version |
|---|---|
| Terraform | >= 1.3 |
| Octopus Deploy Provider | 1.19.x |
| Octopus Deploy | Compatible Cloud or self-hosted instance |

Provider documentation:

https://registry.terraform.io/providers/OctopusDeploy/octopusdeploy/latest/docs

---

## 🔌 Provider Configuration

Configure the Octopus Deploy provider in the consuming Terraform
configuration.

```hcl
terraform {
  required_version = ">= 1.3"

  required_providers {
    octopusdeploy = {
      source  = "OctopusDeploy/octopusdeploy"
      version = "~> 1.19.0"
    }
  }
}

provider "octopusdeploy" {}
```

### 🔐 Authentication

Configure authentication using environment variables.

```bash
export OCTOPUS_URL="https://octopus.example.com"
export OCTOPUS_APIKEY="API-XXXXXXXXXXXXXXXX"
```

Do not commit API keys or other credentials to source control.

---

## 🚀 Usage

```hcl
module "octopusdeploy" {
  source = "./modules/octopusdeploy"

  space_id = "Spaces-1"

  environments = {
    dev = {
      name = "Development"
    }

    sit = {
      name = "SIT"
    }

    uat = {
      name = "UAT"
    }

    prod = {
      name = "Production"
    }
  }

  project_groups = {
    platform = {
      name        = "Platform Engineering"
      description = "Platform engineering projects"
    }
  }

  lifecycles = {
    standard = {
      name = "Standard Deployment"

      phases = [
        {
          name             = "Development"
          environment_keys = ["dev"]
        },
        {
          name             = "Testing"
          environment_keys = ["sit", "uat"]
        },
        {
          name             = "Production"
          environment_keys = ["prod"]
        }
      ]
    }
  }

  projects = {
    application = {
      name              = "Application"
      project_group_key = "platform"
      lifecycle_key     = "standard"
    }
  }
}
```

---

## 🏢 Space Management

The module supports both existing and newly provisioned spaces.

### Existing Space

```hcl
space_id = "Spaces-1"
```

### Create a Space

```hcl
space = {
  name        = "Platform Engineering"
  description = "Platform engineering deployment space"
}
```

---

## 📦 Package Feeds

The module supports the following external package feeds.

| Feed | Input Variable |
|---|---|
| NuGet | `nuget_feeds` |
| Docker Container Registry | `docker_feeds` |
| Azure Container Registry | `acr_feeds` |
| Maven | `maven_feeds` |
| Helm | `helm_feeds` |
| GitHub Repository | `github_feeds` |

### Example

```hcl
nuget_feeds = {
  nuget_org = {
    name     = "NuGet.org"
    feed_uri = "https://api.nuget.org/v3/index.json"
  }
}

docker_feeds = {
  docker_hub = {
    name     = "Docker Hub"
    feed_uri = "https://index.docker.io"
  }
}
```

---

## 🔐 Account Management

| Account Type | Input Variable |
|---|---|
| AWS | `aws_accounts` |
| Azure Service Principal | `azure_accounts` |
| Azure OpenID Connect | `azure_oidc_accounts` |
| Username and Password | `username_password_accounts` |
| Token | `token_accounts` |

Where supported, prefer federated identities and short-lived
credentials over persistent access keys.

---

## 👷 Worker Pools

The module supports static and dynamic worker pools.

```hcl
static_worker_pools = {
  linux = {
    name        = "Linux Workers"
    description = "Self-hosted Linux deployment workers"
    is_default  = false
  }

  windows = {
    name        = "Windows Workers"
    description = "Self-hosted Windows deployment workers"
    is_default  = false
  }
}
```

Dynamic worker availability depends on the Octopus Deploy
hosting arrangement.

Worker registration is managed separately.

---

## 🔑 Git Credentials

Git credentials can be provisioned for repository authentication
and Configuration as Code workflows.

```hcl
git_credentials = {
  github = {
    name        = "GitHub"
    description = "GitHub repository authentication"
    username    = "octopus-service-account"
  }
}
```

Inject the corresponding personal access token securely.

```bash
export TF_VAR_git_credential_passwords='{
  "github": "YOUR_TOKEN"
}'
```

---

## 📋 Runbooks

Runbooks provide operational automation capabilities.

```hcl
runbooks = {
  maintenance = {
    name              = "Application Maintenance"
    description       = "Application maintenance operations"
    project_key       = "application"
    environment_scope = "Specified"
    environment_keys  = ["dev", "prod"]
  }
}
```

Potential runbook use cases include:

- Application restarts
- Database maintenance
- Disaster recovery
- Infrastructure maintenance
- Certificate rotation
- Operational health checks
- Environment cleanup

The module provisions runbook definitions.
Executable runbook processes and steps are managed separately.

---

## 🏷️ Tag Sets

Tag sets provide logical classification for tenants.

```hcl
tag_sets = {
  criticality = {
    name        = "Business Criticality"
    description = "Business service classification"

    tags = [
      {
        name       = "Critical"
        color      = "#E74C3C"
        sort_order = 1
      },
      {
        name       = "Standard"
        color      = "#2ECC71"
        sort_order = 2
      }
    ]
  }
}
```

---

## ⚙️ Project Variables

Project variables support sensitive values and environment scoping.

```hcl
project_variables = {
  application_url = {
    name             = "Application.Url"
    project_key      = "application"
    environment_keys = ["prod"]
    is_sensitive     = false
  }

  database_password = {
    name             = "Database.Password"
    project_key      = "application"
    environment_keys = ["prod"]
    is_sensitive     = true
  }
}
```

Variable values are supplied separately using `variable_values`.

---

## 📥 Inputs

### Core Configuration

| Name | Type | Default |
|---|---|---|
| `space_id` | string | null |
| `space` | object | null |
| `environments` | map(object) | {} |
| `project_groups` | map(object) | {} |
| `projects` | map(object) | {} |
| `lifecycles` | map(object) | {} |
| `channels` | map(object) | {} |
| `library_variable_sets` | map(object) | {} |
| `project_variables` | map(object) | {} |
| `variable_values` | map(string) | {} |
| `tenants` | map(object) | {} |
| `tag_sets` | map(object) | {} |
| `runbooks` | map(object) | {} |
| `git_credentials` | map(object) | {} |
| `git_credential_passwords` | map(string) | {} |

### Accounts

| Name | Type | Sensitive |
|---|---|---|
| `aws_accounts` | map(object) | No |
| `aws_account_secrets` | map(string) | Yes |
| `azure_accounts` | map(object) | No |
| `azure_account_secrets` | map(string) | Yes |
| `azure_oidc_accounts` | map(object) | No |
| `username_password_accounts` | map(object) | No |
| `account_passwords` | map(string) | Yes |
| `token_accounts` | map(object) | No |
| `account_tokens` | map(string) | Yes |

### Feeds

| Name | Type | Sensitive |
|---|---|---|
| `nuget_feeds` | map(object) | No |
| `nuget_feed_passwords` | map(string) | Yes |
| `docker_feeds` | map(object) | No |
| `docker_feed_passwords` | map(string) | Yes |
| `acr_feeds` | map(object) | No |
| `acr_feed_passwords` | map(string) | Yes |
| `maven_feeds` | map(object) | No |
| `maven_feed_passwords` | map(string) | Yes |
| `helm_feeds` | map(object) | No |
| `helm_feed_passwords` | map(string) | Yes |
| `github_feeds` | map(object) | No |
| `github_feed_passwords` | map(string) | Yes |

### Infrastructure

| Name | Type | Default |
|---|---|---|
| `static_worker_pools` | map(object) | {} |
| `dynamic_worker_pools` | map(object) | {} |
| `machine_policies` | map(object) | {} |

All resource collections are optional and default to empty maps.

---

## 📤 Outputs

| Output | Description |
|---|---|
| `space_id` | Octopus Deploy space ID |
| `environments_ids` | Environment IDs |
| `project_groups_ids` | Project group IDs |
| `project_group_ids` | Project group IDs compatibility alias |
| `projects_ids` | Project IDs |
| `lifecycles_ids` | Lifecycle IDs |
| `channels_ids` | Channel IDs |
| `library_variable_sets_ids` | Library variable set IDs |
| `project_variables_ids` | Project variable IDs |
| `tenants_ids` | Tenant IDs |
| `tag_set_ids` | Tag set IDs |
| `git_credential_ids` | Git credential IDs |
| `runbook_ids` | Runbook IDs |
| `account_ids` | Account IDs grouped by type |
| `feed_ids` | Feed IDs grouped by type |
| `worker_pool_ids` | Worker pool IDs grouped by type |
| `machine_policy_ids` | Machine policy IDs |

---

## 🛡️ Security

The following security practices are recommended:

- Store credentials in a dedicated secrets management platform.
- Use short-lived credentials wherever possible.
- Prefer OIDC and workload identity federation.
- Apply least-privilege access to Octopus Deploy API keys.
- Encrypt Terraform state at rest and in transit.
- Restrict access to Terraform state and plan files.
- Enable audit logging.
- Avoid committing sensitive `.tfvars` files.
- Require approval before production deployments.

### ⚠️ Terraform State

Marking a variable as sensitive prevents its value from being
displayed in normal Terraform CLI output.

It does not necessarily prevent the value from being stored
in Terraform state.

---

## 🧪 Validation and Testing

### Terraform Formatting

```bash
terraform fmt -recursive -check
```

### Terraform Initialisation

```bash
terraform init -backend=false
```

### Terraform Validation

```bash
terraform validate
```

### Terraform Linting

```bash
tflint --init
tflint --recursive
```

### Security Scanning

```bash
trivy config .
```

### Policy as Code

Recommended tooling:

| Tool | Purpose |
|---|---|
| TFLint | Terraform linting |
| Trivy | Infrastructure security scanning |
| Checkov | Infrastructure compliance checks |
| OPA / Conftest | Custom policy enforcement |
| Mondoo | Security and compliance assessments |
| Terraform Test | Automated module testing |
| terraform-docs | Automated documentation generation |

---

## 🔄 CI/CD Workflow

Recommended pipeline stages:

```mermaid
flowchart LR
    A[Checkout] --> B[Terraform Format]
    B --> C[Terraform Init]
    C --> D[Terraform Validate]
    D --> E[Lint]
    E --> F[Security Scan]
    F --> G[Terraform Plan]
    G --> H[Policy Checks]
    H --> I[Approval]
    I --> J[Terraform Apply]
```

Production deployments should require explicit approval.

---

## 🏗️ Design Principles

- Declarative infrastructure management
- Strongly typed input variables
- Stable resource addressing using `for_each`
- Separation of configuration and secrets
- Optional resource provisioning
- Centralised input and output declarations
- Reusable resource definitions
- Explicit dependency management
- Space-level resource isolation
- Predictable module interfaces

---

## 📊 Resource Coverage

| Resource | Implementation |
|---|---|
| Spaces | Available |
| Environments | Available |
| Project Groups | Available |
| Projects | Available |
| Lifecycles | Available |
| Channels | Available |
| Library Variable Sets | Available |
| Project Variables | Available |
| Tenants | Available |
| Tag Sets | Available |
| Git Credentials | Available |
| Runbook Definitions | Available |
| Accounts | Partial coverage |
| Package Feeds | Partial coverage |
| Worker Pools | Available |
| Machine Policies | Available |

Implementation availability does not imply successful
provider-backed validation.

---

## 🗺️ Roadmap

- [x] Space management
- [x] Environment management
- [x] Project groups
- [x] Projects
- [x] Deployment lifecycles
- [x] Channels
- [x] Library variable sets
- [x] Project variables
- [x] Tenants
- [x] Tag sets
- [x] Git credentials
- [x] Runbook definitions
- [x] Core account types
- [x] Core package feed types
- [x] Worker pools
- [x] Machine policies
- [ ] Teams
- [ ] User roles and RBAC
- [ ] Service accounts
- [ ] Certificates
- [ ] Deployment targets
- [ ] Deployment processes
- [ ] Runbook processes
- [ ] Scheduled triggers
- [ ] Tenant project associations
- [ ] Library variable set variables
- [ ] AWS OIDC accounts
- [ ] SSH accounts
- [ ] Google Cloud accounts
- [ ] Additional package feed types
- [ ] Automated integration tests
- [ ] OPA policies
- [ ] Mondoo compliance policies
- [ ] Automated documentation generation

---

## 🤝 Contributing

1. Create a feature branch.
2. Implement the required changes.
3. Run Terraform formatting and validation.
4. Run linting and security checks.
5. Update documentation.
6. Submit a pull request for review.

---

## 📚 References

- [Octopus Deploy Documentation](https://octopus.com/docs)
- [Octopus Deploy Terraform Provider](https://registry.terraform.io/providers/OctopusDeploy/octopusdeploy/latest/docs)
- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
- [Terraform Module Development](https://developer.hashicorp.com/terraform/language/modules/develop)
- [Open Policy Agent](https://www.openpolicyagent.org/)
- [Mondoo](https://mondoo.com/)

---

## ⚠️ Project Status

This module is under active development.

Resource schemas and compatibility must be validated against
the selected Octopus Deploy provider version before production use.

---

<p align="center">
  <b>🐙 Octopus Deploy | Terraform | Platform Engineering</b>
</p>

<p align="center">
  Built for secure, scalable and repeatable deployment automation.
</p>
