terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "=4.51.0"
    }
  }
}

provider "azurerm" {
  # Configuration options
   features{}
   subscription_id = ""
}

resource "azurerm_resource_group" "rg" {
  name     = "${var.rgname}"
  location = "${var.rglocation}"
}

resource "azurerm_storage_account" "storage" {
  name                     = lower(replace("${var.prefix}${var.strgaccountname}", "-", ""))
  resource_group_name      = azurerm_resource_group.rgname.name
  location                 = azurerm_resource_group.rglocation.location
  account_tier             = "Standard"
  account_replication_type = "GRS"

}