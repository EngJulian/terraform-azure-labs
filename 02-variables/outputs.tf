output "grupo_nombre" {
  description = "Nombre del grupo de recursos"
  value       = azurerm_resource_group.lab.name
}

output "cuenta_id" {
  description = "ID de la cuenta de almacenamiento en Azure"
  value       = azurerm_storage_account.lab.id
}

output "cuenta_endpoint_blob" {
  description = "URL del servicio Blob"
  value       = azurerm_storage_account.lab.primary_blob_endpoint
}

output "cuenta_clave" {
  description = "Clave de acceso de la cuenta"
  value       = azurerm_storage_account.lab.primary_access_key
  sensitive   = true
}