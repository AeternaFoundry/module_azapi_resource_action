variable "resource_actions" {
  description = <<EOT
Map of resource_actions, attributes below
Required:
    - resource_id
    - type
Optional:
    - action
    - body
    - headers
    - ignore_not_found
    - locks
    - method
    - query_parameters
    - response_export_values
    - retry
    - sensitive_body
    - sensitive_body_version
    - sensitive_response_export_values
    - when
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    resource_id            = string
    type                   = string
    action                 = optional(string)
    body                   = optional(any)
    headers                = optional(map(string))
    ignore_not_found       = optional(bool)
    locks                  = optional(list(string))
    method                 = optional(string)
    query_parameters       = optional(map(any))
    response_export_values = optional(any)
    retry = optional(object({
      error_message_regex  = list(string)
      interval_seconds     = optional(number)
      max_interval_seconds = optional(number)
      multiplier           = optional(number)
      randomization_factor = optional(number)
    }))
    sensitive_body                   = optional(any)
    sensitive_body_version           = optional(map(string))
    sensitive_response_export_values = optional(any)
    when                             = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.resource_actions : (
        v.method == null || (contains(["POST", "PATCH", "PUT", "DELETE", "GET", "HEAD"], v.method))
      )
    ])
    error_message = "must be one of: \"POST\", \"PATCH\", \"PUT\", \"DELETE\", \"GET\", \"HEAD\""
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_actions : (
        v.when == null || (contains(["apply", "destroy"], v.when))
      )
    ])
    error_message = "must be one of: \"apply\", \"destroy\""
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_actions : (
        v.retry == null || (length(distinct(v.retry.error_message_regex)) == length(v.retry.error_message_regex))
      )
    ])
    error_message = "must not contain duplicate values"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_actions : (
        v.retry == null || (length(v.retry.error_message_regex) >= 1)
      )
    ])
    error_message = "must have at least 1 elements"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_actions : (
        v.retry == null || (v.retry.interval_seconds == null || (v.retry.interval_seconds >= 1))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_actions : (
        v.retry == null || (v.retry.interval_seconds == null || (v.retry.interval_seconds <= 120))
      )
    ])
    error_message = "must be at most 120"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_actions : (
        v.retry == null || (v.retry.max_interval_seconds == null || (v.retry.max_interval_seconds >= 1))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_actions : (
        v.retry == null || (v.retry.max_interval_seconds == null || (v.retry.max_interval_seconds <= 300))
      )
    ])
    error_message = "must be at most 300"
  }
  # Note: 5 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

