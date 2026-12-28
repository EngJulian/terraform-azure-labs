resource "azurerm_storage_account" "this" {
  name                            = var.nombre
  resource_group_name             = var.grupo
  location                        = var.ubicacion
  account_tier                    = "Standard"
  account_replication_type        = var.replicacion
  min_tls_version                 = "TLS1_2"
  allow_nested_items_to_be_public = false
  tags                            = var.etiquetas
}