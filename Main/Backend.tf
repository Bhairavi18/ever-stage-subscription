terraform {
  backend "azurerm" {
    resource_group_name  = "jabra-rg"
    storage_account_name = "evstgaccountci0123"
    container_name       = "evstg-terraform-container"
    key                  = "evstg-poc.tfstate"
}
}