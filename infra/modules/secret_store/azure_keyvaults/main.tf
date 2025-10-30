data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "keyvault" {
  name = "${var.environment}-keyvault-athul"
  resource_group_name = var.resource_group_name
  location = var.location
  sku_name = var.sku_name
  tenant_id = var.tenant_id

  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id
    secret_permissions = ["Get", "List", "Set", "Delete", "Purge", "Recover"]
  }
}

resource "azurerm_key_vault_secret" "db_password" {
  name = "${var.environment}-DB-PASSWORD"
  value = var.database_administrator_password
  key_vault_id = azurerm_key_vault.keyvault.id
}

resource "azurerm_key_vault_secret" "db_username" {
  name = "${var.environment}-DB-USERNAME"
  value = var.database_administrator_login
  key_vault_id = azurerm_key_vault.keyvault.id
}

resource "azurerm_key_vault_secret" "db_host" {
  name = "${var.environment}-DB-HOST"
  value = var.database_server_name
  key_vault_id = azurerm_key_vault.keyvault.id
}

resource "azurerm_key_vault_secret" "connection_string" {
  name = "${var.environment}-DB-CONNECTION-STRING"
  value = "postgresql://${var.database_administrator_login}:${var.database_administrator_password}@${var.database_server_name}:5432/${var.database_name}"
  key_vault_id = azurerm_key_vault.keyvault.id
}
