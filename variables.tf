variable "batch_pool_lookup" {
  description = <<EOT
Map of batch_pool_lookup, attributes below
Required:
    - account_name
    - name
    - resource_group_name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    account_name        = string
    name                = string
    resource_group_name = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.batch_pool_lookup : (
        (can(regex("^[a-zA-Z0-9_-]+$", v.name))) && (length(v.name) >= 1 && length(v.name) <= 64)
      )
    ])
    error_message = "all of: any combination of alphanumeric characters including hyphens and underscores are allowed; must be between 1 and 64 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.batch_pool_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.batch_pool_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.batch_pool_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.batch_pool_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.batch_pool_lookup : (
        (can(regex("^[a-z0-9]+$", v.account_name))) && (length(v.account_name) >= 3 && length(v.account_name) <= 24)
      )
    ])
    error_message = "all of: lowercase letters and numbers only are allowed; must be between 3 and 24 characters"
  }
}

