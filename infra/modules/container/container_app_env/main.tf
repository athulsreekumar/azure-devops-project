resource "azurerm_container_app_environment" "cae" {
  name = "${var.environment}-cae"
  resource_group_name = var.resource_group_name
  location = var.location
  log_analytics_workspace_id = var.log_analytics_workspace_id
  infrastructure_subnet_id = var.infrastructure_subnet_id
  internal_load_balancer_enabled = true
  tags = {
    environment = var.environment
  }
}