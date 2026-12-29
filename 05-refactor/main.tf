terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "principal" {
  name     = "rg-lab-refactor"
  location = "eastus"

  tags = {
    ambiente   = "produccion"
    creado_por = "portal"
  }
}

moved {
  from = azurerm_resource_group.app
  to   = azurerm_resource_group.principal
}

resource "azurerm_resource_group" "importado" {
  location   = "eastus"
  name       = "rg-lab-importado"
  tags       = {}
}
