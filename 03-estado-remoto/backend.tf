terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "sttfstatejulian01"
    container_name       = "tfstate"
    key                  = "lab/dev.tfstate"
    use_azuread_auth     = true
  }
}