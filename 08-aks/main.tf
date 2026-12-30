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

locals {
  etiquetas = {
    ambiente       = "lab"
    responsable    = "julian"
    gestionado_por = "terraform"
  }
}

resource "azurerm_resource_group" "aks" {
  name     = "rg-lab-aks"
  location = var.ubicacion
  tags     = local.etiquetas
}

resource "azurerm_container_registry" "acr" {
  name                = "acrlabjulian01"
  resource_group_name = azurerm_resource_group.aks.name
  location            = azurerm_resource_group.aks.location
  sku                 = "Basic"
  admin_enabled       = false
  tags                = local.etiquetas
}

resource "azurerm_kubernetes_cluster" "aks" {
  name                = "aks-lab-julian"
  resource_group_name = azurerm_resource_group.aks.name
  location            = azurerm_resource_group.aks.location
  dns_prefix          = "akslabjulian"
  sku_tier            = "Free"

  default_node_pool {
    name       = "system"
    node_count = 1
    vm_size    = var.tamano_vm
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin      = "azure"
    network_plugin_mode = "overlay"
    pod_cidr            = "192.168.0.0/16"
  }

  oidc_issuer_enabled       = true
  workload_identity_enabled = true

  tags = local.etiquetas
}

resource "azurerm_role_assignment" "acr_pull" {
  principal_id                     = azurerm_kubernetes_cluster.aks.kubelet_identity[0].object_id
  role_definition_name             = "AcrPull"
  scope                            = azurerm_container_registry.acr.id
  skip_service_principal_aad_check = true
}