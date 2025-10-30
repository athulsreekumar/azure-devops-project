variable "environment" {
  type = string
  description = "The environment"
}

variable "resource_group_name" {
  type = string
  description = "The name of the resource group"
}

variable "location" {
  type = string
  description = "The location of the resource group"
}

variable "subnet_id" {
  type        = string
  description = "Subnet ID where the ACR Private Endpoint will be created"
}

variable "vnet_id" {
  type        = string
  description = "VNet ID to link Private DNS zone to"
}