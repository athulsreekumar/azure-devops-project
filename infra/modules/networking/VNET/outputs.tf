output "vnet_id" {
  value = azurerm_virtual_network.vnet.id
}

output "vnet_name" {
  value = azurerm_virtual_network.vnet.name
}

output "subnet1_id" {
  value = azurerm_subnet.subnet1.id
}

output "subnet1_name" {
  value = azurerm_subnet.subnet1.name
}

output "subnet1_address_prefix" {
  value = azurerm_subnet.subnet1.address_prefixes
}

output "subnet2_id" {
  value = azurerm_subnet.subnet2.id
}

output "subnet2_name" {
  value = azurerm_subnet.subnet2.name
}

output "subnet2_address_prefix" {
  value = azurerm_subnet.subnet2.address_prefixes
}

output "subnet3_id" {
  value = azurerm_subnet.subnet3.id
}

output "subnet3_name" {
  value = azurerm_subnet.subnet3.name
}

output "subnet3_address_prefix" {
  value = azurerm_subnet.subnet3.address_prefixes
}