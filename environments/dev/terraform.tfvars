environment   = "dev"
location      = "eastus2"
key_vault_sku = "standard"

common_tags = {
  Environment = "dev"
  ManagedBy   = "Terraform"
  Project     = "Basic-KeyVault-RBAC"
}

resource_groups = {
  "security" = {
    name     = "rg-dev-basic-kv-eastus2-01"
    location = "eastus2"
  }
}

passwords = {
  "admin-pwd" = {
    secret_name   = "dev-admin-password"
    key_vault_key = "core-kv"
    length        = 20
  }
}
