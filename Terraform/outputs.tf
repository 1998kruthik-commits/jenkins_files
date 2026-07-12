output "vm_public_ip" {
  value = azurerm_public_ip.pip.ip_address
}

output "resource_group" {
  value = azurerm_resource_group.rg.name
}

output "storage_account" {
  value = azurerm_storage_account.storage.name
}
