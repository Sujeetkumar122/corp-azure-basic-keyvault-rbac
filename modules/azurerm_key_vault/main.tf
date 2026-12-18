resource "azurerm_key_vault" "kv" {
  for_each = var.key_vaults

  name                       = each.value.name
  location                   = each.value.location
  resource_group_name        = each.value.resource_group_name
  tenant_id                  = each.value.tenant_id
  sku_name                   = each.value.sku_name
  enable_rbac_authorization  = true
  soft_delete_retention_days = each.value.soft_delete_retention_days
  purge_protection_enabled   = each.value.purge_protection_enabled
  tags                       = each.value.tags
}

resource "azurerm_role_assignment" "kv_officer" {
  for_each = var.key_vaults

  scope                = azurerm_key_vault.kv[each.key].id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = each.value.principal_id
}

resource "random_password" "pwd" {
  for_each = var.passwords

  length  = each.value.length
  special = true
}

resource "azurerm_key_vault_secret" "secret" {
  for_each = var.passwords

  name         = each.value.secret_name
  value        = random_password.pwd[each.key].result
  key_vault_id = azurerm_key_vault.kv[each.value.key_vault_key].id
  tags         = each.value.tags

  depends_on = [azurerm_role_assignment.kv_officer]
}
