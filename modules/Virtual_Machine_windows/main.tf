resource "azurerm_windows_virtual_machine" "vm" {
  #count               = var.total
  #name                = "${var.infra}-${var.env}-${var.service}-${count.index+1}-vm"
  name                = var.name
  computer_name       = var.computer_name
  resource_group_name = var.rg_name
  location            = var.location
  size                = var.vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  zone                     = var.zone
  enable_automatic_updates = var.enable_automatic_updates
  patch_mode               = var.patch_mode
  license_type             = var.license_type
  # availability_set_id      = var.availability_set_id
  secure_boot_enabled = var.secure_boot_enabled
  vtpm_enabled = var.vtpm_enabled
  tags = var.tags
  boot_diagnostics {
    storage_account_uri = ""
  }
  network_interface_ids = [
    var.network_interface_ids,
  ]

  os_disk {
    name                 = var.osdisk_name
    caching              = var.os_caching
    storage_account_type = var.os_storage_account_type
    disk_size_gb         = var.osdisk_size
  }

  source_image_reference {
    publisher = var.os_publisher
    offer     = var.os_offer
    sku       = var.os_sku
    version   = "latest"
  }
}
