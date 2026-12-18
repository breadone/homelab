resource "proxmox_virtual_environment_container" "technitium" {
  description           = ""
  environment_variables = {}
  hook_script_file_id   = ""
  node_name             = var.node_name
  pool_id               = null
  protection            = false
  start_on_boot         = true
  started               = true
  tags                  = ["_networking"]
  template              = false
  timeout_clone         = 1800
  timeout_create        = 1800
  timeout_delete        = 60
  timeout_update        = 1800
  unprivileged          = true
  vm_id                 = null
  console {
    enabled   = true
    tty_count = 2
    type      = "tty"
  }
  disk {
    acl           = false
    datastore_id  = "local-lvm"
    mount_options = []
    quota         = false
    replicate     = true
    size          = 4
  }
  features {
    fuse    = false
    keyctl  = false
    mknod   = false
    mount   = []
    nesting = true
  }
  initialization {
    hostname = "technitium"
    dns {
      domain  = ""
      servers = ["1.1.1.1"]
    }
    ip_config {
      ipv4 {
        address = "192.168.213.2/24"
        gateway = "192.168.213.1"
      }
    }
  }
  memory {
    dedicated = 256
    swap      = 512
  }
  network_interface {
    bridge       = "ivmbr"
    enabled      = true
    firewall     = false
    host_managed = false
    mac_address  = "BC:24:11:A3:F3:FF"
    mtu          = 0
    name         = "eth0"
    rate_limit   = 0
    vlan_id      = 0
  }
  operating_system {
    template_file_id = ""
    type             = "debian"
  }
  startup {
    down_delay = -1
    order      = 2
    up_delay   = 20
  }
}

# __generated__ by OpenTofu
resource "proxmox_virtual_environment_container" "logbox" {
  description           = ""
  environment_variables = {}
  hook_script_file_id   = ""
  node_name             = var.node_name
  pool_id               = null
  protection            = false
  start_on_boot         = false
  started               = true
  tags                  = []
  template              = false
  timeout_clone         = 1800
  timeout_create        = 1800
  timeout_delete        = 60
  timeout_update        = 1800
  unprivileged          = true
  vm_id                 = null
  console {
    enabled   = true
    tty_count = 2
    type      = "tty"
  }
  cpu {
    architecture = "amd64"
    cores        = 4
    limit        = 0
  }
  disk {
    acl           = false
    datastore_id  = "local-lvm"
    mount_options = []
    quota         = false
    replicate     = true
    size          = 64
  }
  features {
    fuse    = false
    keyctl  = false
    mknod   = false
    mount   = []
    nesting = true
  }
  initialization {
    hostname = "logbox"
    ip_config {
      ipv4 {
        address = "dhcp"
        gateway = ""
      }
      ipv6 {
        address = "dhcp"
        gateway = ""
      }
    }
  }
  memory {
    dedicated = 4096
    swap      = 512
  }
  network_interface {
    bridge       = "ivmbr"
    enabled      = true
    firewall     = false
    host_managed = false
    mac_address  = "BC:24:11:CB:CE:DC"
    mtu          = 0
    name         = "eth0"
    rate_limit   = 0
    vlan_id      = 0
  }
  operating_system {
    template_file_id = ""
    type             = "debian"
  }
}

# __generated__ by OpenTofu
resource "proxmox_virtual_environment_container" "tsbox" {
  description           = ""
  environment_variables = {}
  hook_script_file_id   = ""
  node_name             = var.node_name
  pool_id               = null
  protection            = false
  start_on_boot         = false
  started               = true
  tags                  = ["_networking"]
  template              = false
  timeout_clone         = 1800
  timeout_create        = 1800
  timeout_delete        = 60
  timeout_update        = 1800
  unprivileged          = true
  vm_id                 = null
  console {
    enabled   = true
    tty_count = 2
    type      = "tty"
  }
  device_passthrough {
    deny_write = false
    gid        = 0
    mode       = "0660"
    path       = "/dev/net/tun"
    uid        = 0
  }
  disk {
    acl           = false
    datastore_id  = "local-lvm"
    mount_options = []
    quota         = false
    replicate     = true
    size          = 8
  }
  features {
    fuse    = false
    keyctl  = false
    mknod   = false
    mount   = []
    nesting = true
  }
  initialization {
    hostname = "tsbox"
    ip_config {
      ipv4 {
        address = "dhcp"
        gateway = ""
      }
      ipv6 {
        address = "dhcp"
        gateway = ""
      }
    }
    ip_config {
      ipv4 {
        address = "dhcp"
        gateway = ""
      }
      ipv6 {
        address = "dhcp"
        gateway = ""
      }
    }
  }
  memory {
    dedicated = 512
    swap      = 512
  }
  network_interface {
    bridge       = "vmbr0"
    enabled      = true
    firewall     = false
    host_managed = false
    mac_address  = "BC:24:11:3C:4B:80"
    mtu          = 0
    name         = "eth0"
    rate_limit   = 0
    vlan_id      = 0
  }
  network_interface {
    bridge       = "ivmbr"
    enabled      = true
    firewall     = false
    host_managed = false
    mac_address  = "BC:24:11:10:89:C6"
    mtu          = 0
    name         = "eth1"
    rate_limit   = 0
    vlan_id      = 0
  }
  operating_system {
    template_file_id = ""
    type             = "debian"
  }
}

# __generated__ by OpenTofu
resource "proxmox_virtual_environment_container" "gpubox" {
  description           = ""
  environment_variables = {}
  hook_script_file_id   = ""
  node_name             = var.node_name
  pool_id               = null
  protection            = false
  start_on_boot         = true
  started               = true
  tags                  = []
  template              = false
  timeout_clone         = 1800
  timeout_create        = 1800
  timeout_delete        = 60
  timeout_update        = 1800
  unprivileged          = false
  vm_id                 = null
  console {
    enabled   = true
    tty_count = 2
    type      = "tty"
  }
  cpu {
    architecture = "amd64"
    cores        = 2
    limit        = 0
  }
  device_passthrough {
    deny_write = false
    gid        = 0
    mode       = "0660"
    path       = "/dev/dri/renderD128"
    uid        = 0
  }
  disk {
    acl           = false
    datastore_id  = "local-lvm"
    mount_options = []
    quota         = false
    replicate     = true
    size          = 24
  }
  features {
    fuse    = false
    keyctl  = false
    mknod   = false
    mount   = ["nfs"]
    nesting = true
  }
  initialization {
    hostname = "gpubox"
    dns {
      domain  = ""
      servers = ["192.168.213.2"]
    }
    ip_config {
      ipv4 {
        address = "dhcp"
        gateway = ""
      }
      ipv6 {
        address = "dhcp"
        gateway = ""
      }
    }
  }
  memory {
    dedicated = 4096
    swap      = 512
  }
  network_interface {
    bridge       = "ivmbr"
    enabled      = true
    firewall     = false
    host_managed = false
    mac_address  = "BC:24:11:73:35:CA"
    mtu          = 0
    name         = "eth0"
    rate_limit   = 0
    vlan_id      = 0
  }
  operating_system {
    template_file_id = ""
    type             = "debian"
  }
  startup {
    down_delay = -1
    order      = 21
    up_delay   = -1
  }
}

# __generated__ by OpenTofu
