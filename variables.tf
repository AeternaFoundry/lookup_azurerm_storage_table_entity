variable "storage_table_entity_lookup" {
  description = <<EOT
Map of storage_table_entity_lookup, attributes below
Required:
    - partition_key
    - row_key
    - storage_table_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    partition_key    = string
    row_key          = string
    storage_table_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.storage_table_entity_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.storage_table_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_table_entity_lookup : (
        length(v.partition_key) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_table_entity_lookup : (
        length(v.row_key) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

