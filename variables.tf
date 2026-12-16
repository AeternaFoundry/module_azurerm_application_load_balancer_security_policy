variable "application_load_balancer_security_policies" {
  description = <<EOT
Map of application_load_balancer_security_policies, attributes below
Required:
    - application_load_balancer_id
    - location
    - name
    - web_application_firewall_policy_id
Optional:
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    application_load_balancer_id       = string
    location                           = string
    name                               = string
    web_application_firewall_policy_id = string
    tags                               = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.application_load_balancer_security_policies : (
        can(regex("^[a-zA-Z0-9]([a-zA-Z0-9_.-]{0,62}[a-zA-Z0-9])?$", v.name))
      )
    ])
    error_message = "`name` must begin with a letter or number, end with a letter and number, and must be between 1 and 64 characters long and can only contain letters, numbers, underscores(_), periods(.), and hyphens(-)."
  }
  validation {
    condition = alltrue([
      for k, v in var.application_load_balancer_security_policies : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.application_load_balancer_security_policies : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 7 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

