variable "rgname"{
  type = string
  description = "used for resource group naming"
}

variable "location"{
   type = string
   description = "used for resource group location"
   default = "westus"
}

variable "prefix" {
  type = string
  description = "The prefix used for all resources in this example"
}

variable "vnet_cidr_prefix" {
  type = string
  description = "This variable defines address space for vnet"
}

variable "subnet_cidr_prefix" {
  type = string
  description = "This variable defines address space for subnetnet"
}

variable "subnet" {
  type = string
  description = "This variable defines subnet name"
}