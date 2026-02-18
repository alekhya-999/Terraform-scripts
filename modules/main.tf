terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "=4.51.0"
    }
  }
}

module "storage" {
  source              = "./Storage-Module/"
  strgaccountname     = "terraformstrg254"
  rgname              = "module-rg"
  rglocation          = "eastus"
  prefix               = "dev"
}