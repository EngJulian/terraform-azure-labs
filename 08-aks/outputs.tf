output "grupo" {
  value = azurerm_resource_group.aks.name
}

output "aks_nombre" {
  value = azurerm_kubernetes_cluster.aks.name
}

output "acr_servidor" {
  value = azurerm_container_registry.acr.login_server
}