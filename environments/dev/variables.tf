variable "environment" {
  description = "Target deployment environment"
  type        = string
  default     = "dev"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "eastus2"
}

variable "common_tags" {
  description = "Baseline tags"
  type        = map(string)
  default     = {}
}

variable "resource_groups" {
  description = "Map of resource groups"
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))
}

variable "key_vault_sku" {
  description = "Key Vault SKU"
  type        = string
  default     = "standard"
}

variable "passwords" {
  description = "Map of passwords to auto-generate"
  type = map(object({
    secret_name   = string
    key_vault_key = string
    length        = optional(number, 20)
    tags          = optional(map(string), {})
  }))
  default = {}
}
