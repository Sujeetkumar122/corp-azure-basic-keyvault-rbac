environment   = "prod"
location      = "eastus2"
key_vault_sku = "premium"

common_tags = {
  Environment = "prod"
  ManagedBy   = "Terraform"
  Project     = "Basic-KeyVault-RBAC"
}

resource_groups = {
  "security" = {
    name     = "rg-prod-basic-kv-eastus2-01"
    location = "eastus2"
  }
}

passwords = {
  "admin-pwd" = {
    secret_name   = "prod-admin-password"
    key_vault_key = "core-kv"
    length        = 24
  }
}
