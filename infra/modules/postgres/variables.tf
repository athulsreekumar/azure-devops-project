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

variable "database_server_name" {
  type = string
  description = "The name of the database server"
}

variable "database_administrator_login" {
  type = string
  description = "The administrator login for the database"
}

variable "database_administrator_password" {
  type = string
  description = "The administrator password for the database"
}

variable "database_name" {
  type = string
  description = "The name of the database"
}

variable "subnet1_id" {
  type = string
  description = "The ID of the subnet"
}

variable "vnet_id" {
  type = string
  description = "The ID of the virtual network"
}