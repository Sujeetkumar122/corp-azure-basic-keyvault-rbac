variable "key_vaults" {
  description = "Map of RBAC-enabled Key Vaults"
  type = map(object({
    name                       = string
    location                   = string
    resource_group_name        = string
    tenant_id                  = string
    principal_id               = string
    sku_name                   = optional(string, "standard")
    soft_delete_retention_days = optional(number, 7)
    purge_protection_enabled   = optional(bool, false)
    tags                       = optional(map(string), {})
  }))
}

variable "passwords" {
  description = "Map of passwords to auto-generate and store"
  type = map(object({
    secret_name   = string
    key_vault_key = string
    length        = optional(number, 20)
    tags          = optional(map(string), {})
  }))
  default = {}
}
