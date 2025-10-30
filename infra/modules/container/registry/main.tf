resource "azurerm_container_registry" "registry" {
  name = "${var.environment}acrathul"
  resource_group_name = var.resource_group_name
  location = var.location
  sku = "Basic"
  admin_enabled = true
#   public_network_access_enabled = false
  tags = {
    environment = var.environment
  }
}
