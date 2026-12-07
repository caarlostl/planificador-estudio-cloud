
resource "azurerm_managed_disk" "main" {
  name                 = "${var.project_name}-${var.environment}-disk"
  location             = var.location
  resource_group_name  = var.resource_group_name
  storage_account_type = "Standard_LRS"
  create_option        = "Empty"
  disk_size_gb         = 10
  zone                 = "2"
}

resource "azurerm_virtual_machine_data_disk_attachment" "main" {
  managed_disk_id    = azurerm_managed_disk.main.id
  virtual_machine_id = var.vm_id
  lun                = 0
  caching            = "ReadWrite"
}
