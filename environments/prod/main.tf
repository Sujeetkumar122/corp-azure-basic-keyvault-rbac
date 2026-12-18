module "resource_groups" {
  source          = "../../modules/azurerm_resource_group"
  resource_groups = var.resource_groups
}

module "key_vault" {
  source = "../../modules/azurerm_key_vault"
  key_vaults = {
    "core-kv" = {
      name                       = "kv-${var.environment}-rbacbasic-01"
      location                   = var.location
      resource_group_name        = module.resource_groups.resource_group_names["security"]
      tenant_id                  = data.azurerm_client_config.current.tenant_id
      principal_id               = data.azurerm_client_config.current.object_id
      sku_name                   = var.key_vault_sku
      soft_delete_retention_days = 90
      purge_protection_enabled   = true
      tags                       = var.common_tags
    }
  }
  passwords  = var.passwords
  depends_on = [module.resource_groups]
}
