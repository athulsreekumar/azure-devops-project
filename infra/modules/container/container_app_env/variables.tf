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

variable "log_analytics_workspace_id" {
  type = string
  description = "The ID of the log analytics workspace"
}

variable "infrastructure_subnet_id" {
  type = string
  description = "The ID of the infrastructure subnet"
}