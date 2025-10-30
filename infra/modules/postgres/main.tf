resource "azurerm_postgresql_flexible_server" "database_server" {
  name                = "${var.environment}-${var.database_server_name}"
  resource_group_name = var.resource_group_name
  location            = var.location
  version             = "15"

  administrator_login    = var.database_administrator_login
  administrator_password = var.database_administrator_password

  sku_name                        = "B_Standard_B1ms"
  storage_mb                      = 32768
  backup_retention_days           = 7
  geo_redundant_backup_enabled    = false
  public_network_access_enabled   = false
  delegated_subnet_id             = var.subnet1_id
  private_dns_zone_id             = azurerm_private_dns_zone.pg.id
  zone         = 1
}

resource "azurerm_postgresql_flexible_server_database" "database" {
  name                = var.database_name
  server_id = azurerm_postgresql_flexible_server.database_server.id
  charset             = "UTF8"
  collation           = "en_US.utf8"
}

resource "azurerm_private_dns_zone" "pg" {
  name                = "privatelink.postgres.database.azure.com"
  resource_group_name = var.resource_group_name
}

resource "azurerm_private_dns_zone_virtual_network_link" "pg_vnetlink" {
  name                  = "${var.environment}-pvt-dns-link-pg"
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.pg.name
  virtual_network_id    = var.vnet_id
  registration_enabled  = false
}
