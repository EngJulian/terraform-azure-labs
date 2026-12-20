terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

# El subscription_id se lee de la variable de entorno ARM_SUBSCRIPTION_ID
provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "lab" {
  name     = "rg-lab-tf"
  location = "eastus"
}

resource "azurerm_storage_account" "lab" {
  name                     = "sttflabjulian01"
  resource_group_name      = azurerm_resource_group.lab.name
  location                 = azurerm_resource_group.lab.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    ambiente = "lab"
  }
}