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

#terraform backend where state file of this resource is stored
# terraform {
#   backend "azurerm" {
#     access_key           = ""  # Can also be set via `ARM_ACCESS_KEY` environment variable.
#     storage_account_name = ""                                 # Can be passed via `-backend-config=`"storage_account_name=<storage account name>"` in the `init` command.
#     container_name       = ""                                  # Can be passed via `-backend-config=`"container_name=<container name>"` in the `init` command.
#     key                  = ""                   # Can be passed via `-backend-config=`"key=<blob key name>"` in the `init` command.
#   }
# }


#create resourcegroup
resource "azurerm_resource_group" "RG" {
  name     = "${var.rgname}"
  location = "${var.rglocation}"
}