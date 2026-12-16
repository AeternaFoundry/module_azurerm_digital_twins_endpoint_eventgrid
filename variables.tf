variable "digital_twins_endpoint_eventgrids" {
  description = <<EOT
Map of digital_twins_endpoint_eventgrids, attributes below
Required:
    - digital_twins_id
    - eventgrid_topic_endpoint
    - eventgrid_topic_primary_access_key
    - eventgrid_topic_secondary_access_key
    - name
Optional:
    - dead_letter_storage_secret
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    digital_twins_id                     = string
    eventgrid_topic_endpoint             = string
    eventgrid_topic_primary_access_key   = string
    eventgrid_topic_secondary_access_key = string
    name                                 = string
    dead_letter_storage_secret           = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_endpoint_eventgrids : (
        (length(v.name) >= 3 && length(v.name) <= 63) && (can(regex("^[A-Za-z0-9][A-Za-z0-9-]+[A-Za-z0-9]$", v.name)))
      )
    ])
    error_message = "all of: must be between 3 and 63 characters; must begin with a letter or number, end with a letter or number and contain only letters, numbers, and hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_endpoint_eventgrids : (
        can(regex("^(/[^/]+/[^/]+)+$", v.digital_twins_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_endpoint_eventgrids : (
        length(v.eventgrid_topic_primary_access_key) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_endpoint_eventgrids : (
        length(v.eventgrid_topic_secondary_access_key) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_endpoint_eventgrids : (
        v.dead_letter_storage_secret == null || (length(v.dead_letter_storage_secret) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

