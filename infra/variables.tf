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

variable "database_owner" {
  type = string
  description = "The owner of the database"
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
variable "subscription_id" {
  type = string
  description = "The ID of the subscription"
}

variable "tenant_id" {
  type = string
  description = "The ID of the tenant"
}
variable "client_id" {
  type = string
  description = "The ID of the client"
}
variable "client_secret" {
  type = string
  description = "The secret of the client"
}
