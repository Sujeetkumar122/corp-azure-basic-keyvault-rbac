output "key_vault_ids" {
  description = "Provisioned Key Vault IDs"
  value       = module.key_vault.key_vault_ids
}

output "key_vault_uris" {
  description = "Provisioned Key Vault URIs"
  value       = module.key_vault.key_vault_uris
}
