resource "azurerm_resource_group" "example" {
  name     = "example-resources"
  location = "japaneast"
}

resource "azurerm_storage_account" "example" {
  name                     = "examplestoracc${random_integer.suffix.result}"
  resource_group_name      = azurerm_resource_group.example.name
  location                 = azurerm_resource_group.example.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

resource "azurerm_storage_container" "images" {
  name                  = "images"
  storage_account_name  = azurerm_storage_account.example.name
  container_access_type = "private"
}

resource "random_integer" "suffix" {
  min = 10000
  max = 99999
}

resource "azurerm_storage_blob" "image" {
  name                   = basename(var.image_path)
  storage_account_name   = azurerm_storage_account.example.name
  storage_container_name = azurerm_storage_container.images.name
  type                   = "Block"
  source                 = var.image_path
}
