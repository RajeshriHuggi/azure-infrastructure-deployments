resource "azurerm_resource_group" "lab" {
  name = var.resource_group_name
  location = var.location
  tags = { environment = "lab" }
}
resource "azurerm_storage_account" "lab" {
  name = var.storage_account_name
  resource_group_name = azurerm_resource_group.lab.name
  location = azurerm_resource_group.lab.location
  account_tier = "Standard"
  account_replication_type = "LRS"
  min_tls_version = "TLS1_2"
  https_traffic_only_enabled = true
  public_network_access_enabled = false
  allow_nested_items_to_be_public = false
  shared_access_key_enabled = false
  tags = { environment = "lab" }
}
