resource "azurerm_resource_group" "rg_block" {
  for_each = var.rg_map
  name = each.value.name
  location = each.value.location
}

resource "azurerm_storage_account" "storage_block" {
  for_each = var.stg_map
  name                     = each.value.name
  resource_group_name      = each.value.resource_group_name
  location                 = each.value.location
  account_tier             = "Standard"
  account_replication_type = "GRS"

  tags = {
    environment = "staging"
  }
}