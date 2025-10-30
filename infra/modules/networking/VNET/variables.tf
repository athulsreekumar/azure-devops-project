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

variable "vnet_name" {
  type = string
  description = "The name of the virtual network"
}

variable "address_space" {
  type = list(string)
  description = "The address space of the virtual network"
}

variable "subnet1_name" {
  type = string
  description = "The name of the subnet"
}

variable "subnet1_address_prefix" {
  type = string
  description = "The address prefix of the subnet"
}

variable "subnet2_name" {
  type = string
  description = "The name of the subnet"
}

variable "subnet2_address_prefix" {
  type = string
  description = "The address prefix of the subnet"
}

variable "subnet3_name" {
  type = string
  description = "The name of the subnet"
}

variable "subnet3_address_prefix" {
  type = string
  description = "The address prefix of the subnet"
}