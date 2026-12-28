terraform {
  required_providers {
    azurerm = {
        source = "hashicorp/azurerm"
        version = "~> 4.0"
    }
  }
}

provider "azurerm" {
    features {}
}

locals {
  etiquetas = {
    ambiente = "lab"
    responsable = "julian"
    gestionado_por = "terraform"
  }
  cuentas = {
    logs    = { nombre = "stlogsjulian01", replicacion = "LRS" }
    backups = { nombre = "stbackupsjulian01", replicacion = "GRS" }
    datos   = { nombre = "stdatosjulian01", replicacion = "LRS" }
  }
}

resource "azurerm_resource_group" "lab" {
  name = "rg-lab-modulos"
  location = "eastus"
  tags = local.etiquetas
}

module "cuentas" {
  source   = "./modulos/cuenta-almacenamiento"
  for_each = local.cuentas

  nombre      = each.value.nombre
  replicacion = each.value.replicacion
  grupo       = azurerm_resource_group.lab.name
  ubicacion   = azurerm_resource_group.lab.location
  etiquetas   = local.etiquetas
}