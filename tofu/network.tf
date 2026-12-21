resource "proxmox_virtual_environment_network_linux_bridge" "vmbr0" {
  node_name = var.node_name
  name      = "vmbr0"
  address   = "192.168.88.5/24"
  gateway   = "192.168.88.1"
  ports     = ["enp4s0"]
  autostart = true
}

resource "proxmox_virtual_environment_network_linux_bridge" "ivmbr" {
  node_name = var.node_name
  name      = "ivmbr"
  address   = "192.168.213.5/24"
  autostart = true
}