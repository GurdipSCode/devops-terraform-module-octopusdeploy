resource "octopusdeploy_machine_policy" "this" {
  for_each = var.machine_policies

  space_id    = local.space_id
  name        = each.value.name
  description = each.value.description

  connection_connect_timeout = (
    each.value.connection_connect_timeout_seconds * 1000000000
  )

  connection_retry_count_limit = each.value.connection_retry_count_limit

  connection_retry_sleep_interval = (
    each.value.connection_retry_sleep_interval_seconds * 1000000000
  )

  connection_retry_time_limit = (
    each.value.connection_retry_time_limit_seconds * 1000000000
  )

  polling_request_queue_timeout = (
    each.value.polling_request_queue_timeout_seconds * 1000000000
  )

  dynamic "machine_connectivity_policy" {
    for_each = each.value.connectivity_policy == null ? [] : [
      each.value.connectivity_policy
    ]

    content {
      machine_connectivity_behavior = (
        machine_connectivity_policy.value.behavior
      )
    }
  }

  dynamic "machine_cleanup_policy" {
    for_each = each.value.cleanup_policy == null ? [] : [
      each.value.cleanup_policy
    ]

    content {
      delete_machines_behavior = (
        machine_cleanup_policy.value.behavior
      )

      delete_machines_elapsed_timespan = (
        machine_cleanup_policy.value.elapsed_seconds * 1000000000
      )
    }
  }

  dynamic "machine_health_check_policy" {
    for_each = each.value.health_check_policy == null ? [] : [
      each.value.health_check_policy
    ]

    content {
      health_check_type = machine_health_check_policy.value.type

      health_check_interval = (
        machine_health_check_policy.value.interval_seconds * 1000000000
      )

      bash_health_check_policy {
        run_type    = machine_health_check_policy.value.bash_run_type
        script_body = machine_health_check_policy.value.bash_script
      }

      powershell_health_check_policy {
        run_type    = machine_health_check_policy.value.powershell_run_type
        script_body = machine_health_check_policy.value.powershell_script
      }
    }
  }

  dynamic "machine_update_policy" {
    for_each = each.value.update_policy == null ? [] : [
      each.value.update_policy
    ]

    content {
      calamari_update_behavior = (
        machine_update_policy.value.calamari_update_behavior
      )

      tentacle_update_behavior = (
        machine_update_policy.value.tentacle_update_behavior
      )

      kubernetes_agent_update_behavior = (
        machine_update_policy.value.kubernetes_agent_update_behavior
      )
    }
  }
}
