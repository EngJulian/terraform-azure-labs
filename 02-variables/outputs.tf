output "grupo" {
  description = "Nombre del grupo de recursos"
  value       = azurerm_resource_group.lab.name
}

output "storage" {
  description = "Nombre de la cuenta de almacenamiento"
  value       = azurerm_storage_account.lab.name
}

output "tenant_id" {
  description = "Tenant de la sesión actual (leído con un data source)"
  value       = data.azurerm_client_config.actual.tenant_id
}

output "storage_key" {
  description = "Clave de acceso de la cuenta de almacenamiento"
  value       = azurerm_storage_account.lab.primary_access_key
  sensitive   = true
}