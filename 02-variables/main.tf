# Lee datos de la sesión actual (no crea nada)
data "azurerm_client_config" "actual" {}

# Sufijo aleatorio para que el nombre de la cuenta de almacenamiento sea único
resource "random_string" "sufijo" {
  length  = 5
  special = false
  upper   = false
}

resource "azurerm_resource_group" "lab" {
  name     = "rg-${local.nombre_base}"
  location = var.ubicacion
  tags     = local.etiquetas
}

resource "azurerm_storage_account" "lab" {
  name                     = "st${var.prefijo}${var.ambiente}${random_string.sufijo.result}"
  resource_group_name      = azurerm_resource_group.lab.name
  location                 = azurerm_resource_group.lab.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  tags                     = local.etiquetas
}