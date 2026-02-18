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
   subscription_id = "d4416119-70be-48b5-b868-61c6eed8416d"
}


#create resourcegroup
resource "azurerm_resource_group" "RG" {
  name     = "${var.rgname}"
  location = "${var.rglocation}"
}