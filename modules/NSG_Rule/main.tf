resource "azurerm_network_security_rule" "name" {
  name                        = var.nsgrule-name
  priority                    = var.nsgrule-priority
  direction                   = var.nsgrule-direction
  access                      = var.nsgrule-access
  protocol                    = var.nsgrule-protocol
  source_port_range           = var.nsgrule-source-port-range
  destination_port_range      = var.nsgrule-destination-port-range
  source_address_prefix       = var.nsgrule-source-address-prefix
  destination_address_prefix  = var.nsgrule-destination-address-prefix
  resource_group_name         = var.nsg_rule_rg_name
  network_security_group_name = var.nsg_name
}