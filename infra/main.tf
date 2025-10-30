resource "azurerm_resource_group" "rg" {
  name     = "${var.environment}-${var.resource_group_name}"
  location = var.location
}

module "VNET" {
  source = "./modules/networking/VNET"
  environment = var.environment
  resource_group_name = "${var.environment}-${var.resource_group_name}"
  location = var.location
  vnet_name = var.vnet_name
  address_space = var.address_space
  subnet1_name = var.subnet1_name
  subnet1_address_prefix = var.subnet1_address_prefix
  subnet2_name = var.subnet2_name
  subnet2_address_prefix = var.subnet2_address_prefix
  subnet3_name = var.subnet3_name
  subnet3_address_prefix = var.subnet3_address_prefix
}

module "postgres" {
  source = "./modules/postgres"
  environment = var.environment
  resource_group_name = "${var.environment}-${var.resource_group_name}"
  location = var.location
  database_server_name = var.database_server_name
  database_administrator_login = var.database_administrator_login
  database_administrator_password = var.database_administrator_password
  database_name = var.database_name
  subnet1_id = module.VNET.subnet1_id
  vnet_id = module.VNET.vnet_id
}

module "keyvault" {
  source = "./modules/secret_store/azure_keyvaults"
  environment = var.environment
  resource_group_name = "${var.environment}-${var.resource_group_name}"
  location = var.location
  sku_name = "standard"
  tenant_id = var.tenant_id
  database_administrator_password = var.database_administrator_password
  database_administrator_login = var.database_administrator_login
  database_server_name = var.database_server_name
  database_name = var.database_name
}

module "loganalytics" {
  source = "./modules/monitor/loganalytics"
  environment = var.environment
  resource_group_name = "${var.environment}-${var.resource_group_name}"
  location = var.location
}

module "container_app_env" {
  source = "./modules/container/container_app_env"
  environment = var.environment
  resource_group_name = "${var.environment}-${var.resource_group_name}"
  location = var.location
  log_analytics_workspace_id = module.loganalytics.log_analytics_workspace_id
  infrastructure_subnet_id = module.VNET.subnet2_id
}

module "container_registry" {
  source = "./modules/container/registry"
  environment = var.environment
  resource_group_name = "${var.environment}-${var.resource_group_name}"
  location = var.location
  subnet_id = module.VNET.subnet3_id
  vnet_id   = module.VNET.vnet_id
}

