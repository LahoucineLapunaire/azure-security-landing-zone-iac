resource "azurerm_storage_account" "smoke" {
  name                     = "stzerotrustsmokelab001"
  resource_group_name      = "rg-zero-trust-lab"
  location                 = "westeurope"
  account_tier             = "Standard"
  account_replication_type = "LRS"

  # Intentionally insecure for Milestone 1 Red-X validation:
  public_network_access_enabled = true
}
