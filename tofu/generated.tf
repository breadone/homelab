# __generated__ by OpenTofu
# Please review these resources and move them into your main configuration files.

# __generated__ by OpenTofu
resource "proxmox_virtual_environment_container" "technitium" {
  delete_unreferenced_disks_on_destroy = false
  description                          = ""
  environment_variables                = {}
  hook_script_file_id                  = ""
  migrate                              = false
  node_name                            = "breadbox"
  pool_id                              = null
  protection                           = false
  purge_on_destroy                     = true
  start_on_boot                        = true
  started                              = true
  tags                                 = ["_networking"]
  template                             = false
  timeout_clone                        = 1800
  timeout_create                       = 1800
  timeout_delete                       = 60
  timeout_migrate                      = 1800
  timeout_update                       = 1800
  unprivileged                         = true
  vm_id                                = null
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
    entrypoint = ""
    hostname   = "technitium"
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
  delete_unreferenced_disks_on_destroy = false
  description                          = ""
  environment_variables                = {}
  hook_script_file_id                  = ""
  migrate                              = false
  node_name                            = "breadbox"
  pool_id                              = null
  protection                           = false
  purge_on_destroy                     = true
  start_on_boot                        = false
  started                              = true
  tags                                 = []
  template                             = false
  timeout_clone                        = 1800
  timeout_create                       = 1800
  timeout_delete                       = 60
  timeout_migrate                      = 1800
  timeout_update                       = 1800
  unprivileged                         = true
  vm_id                                = null
  console {
    enabled   = true
    tty_count = 2
    type      = "tty"
  }
  cpu {
    architecture = "amd64"
    cores        = 4
    limit        = 0
    units        = 0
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
    entrypoint = ""
    hostname   = "logbox"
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
resource "proxmox_virtual_environment_vm" "storagebox" {
  acpi                                 = true
  bios                                 = "seabios"
  boot_order                           = ["scsi0", "ide2", "net0"]
  delete_unreferenced_disks_on_destroy = true
  description                          = "conf\nscsi1: /dev/Data/media,backup=0,size=1776652M\nscsi2: /dev/Data/datacore,backup=0,size=128G\n\nfstab\nUUID=1c8e34aa-8ae1-4abe-a202-243598992b1e  /ext/media  ext4  defaults,nofail  0  2\nUUID=38eda163-634f-4074-97bd-6368619af1e1  /ext/datacore  ext4  defaults,nofail  0  2\n\nexports\n/ext/media     192.168.213.0/24(rw,sync,no_subtree_check,no_root_squash,insecure)"
  hook_script_file_id                  = ""
  hotplug                              = null
  keyboard_layout                      = "en-us"
  kvm_arguments                        = ""
  mac_addresses                        = ["BC:24:11:8A:42:F5", "BC:24:11:55:47:16"]
  machine                              = ""
  migrate                              = false
  name                                 = "storagebox"
  network_device = [{
    bridge       = "vmbr0"
    disconnected = false
    enabled      = true
    firewall     = false
    mac_address  = "BC:24:11:8A:42:F5"
    model        = "virtio"
    mtu          = 0
    queues       = 0
    rate_limit   = 0
    trunks       = ""
    vlan_id      = 0
    }, {
    bridge       = "ivmbr"
    disconnected = false
    enabled      = true
    firewall     = false
    mac_address  = "BC:24:11:55:47:16"
    model        = "virtio"
    mtu          = 0
    queues       = 0
    rate_limit   = 0
    trunks       = ""
    vlan_id      = 0
  }]
  node_name           = "breadbox"
  on_boot             = true
  pool_id             = ""
  protection          = false
  purge_on_destroy    = true
  reboot              = false
  reboot_after_update = true
  scsi_hardware       = "virtio-scsi-single"
  started             = true
  stop_on_destroy     = false
  tablet_device       = true
  tags                = []
  template            = false
  timeout_clone       = 1800
  timeout_create      = 1800
  timeout_migrate     = 1800
  timeout_reboot      = 1800
  timeout_shutdown_vm = 1800
  timeout_start_vm    = 1800
  timeout_stop_vm     = 300
  vm_id               = 108
  cdrom {
    file_id   = "local:iso/debian-13.6.0-amd64-netinst.iso"
    interface = "ide2"
  }
  cpu {
    affinity     = ""
    architecture = ""
    cores        = 2
    flags        = []
    hotplugged   = 0
    limit        = 0
    numa         = false
    sockets      = 1
    type         = "x86-64-v2-AES"
    units        = 0
  }
  disk {
    aio               = "io_uring"
    backup            = true
    cache             = "none"
    datastore_id      = "local-lvm"
    discard           = "on"
    file_format       = "raw"
    file_id           = ""
    import_from       = ""
    interface         = "scsi0"
    iothread          = true
    path_in_datastore = "vm-108-disk-0"
    queues            = 0
    replicate         = true
    serial            = ""
    size              = 8
    ssd               = true
  }
  disk {
    aio               = "io_uring"
    backup            = false
    cache             = "none"
    datastore_id      = ""
    discard           = "ignore"
    file_format       = ""
    file_id           = ""
    import_from       = ""
    interface         = "scsi1"
    iothread          = false
    path_in_datastore = "/dev/Data/media"
    queues            = 0
    replicate         = true
    serial            = ""
    size              = 1735
    ssd               = false
  }
  disk {
    aio               = "io_uring"
    backup            = false
    cache             = "none"
    datastore_id      = ""
    discard           = "ignore"
    file_format       = ""
    file_id           = ""
    import_from       = ""
    interface         = "scsi2"
    iothread          = false
    path_in_datastore = "/dev/Data/datacore"
    queues            = 0
    replicate         = true
    serial            = ""
    size              = 128
    ssd               = false
  }
  disk {
    aio               = "io_uring"
    backup            = true
    cache             = "none"
    datastore_id      = "local-lvm"
    discard           = "on"
    file_format       = "raw"
    file_id           = ""
    import_from       = ""
    interface         = "scsi3"
    iothread          = true
    path_in_datastore = "vm-108-disk-1"
    queues            = 0
    replicate         = true
    serial            = ""
    size              = 600
    ssd               = true
  }
  memory {
    dedicated      = 4096
    floating       = 0
    hugepages      = ""
    keep_hugepages = false
    shared         = 0
  }
  operating_system {
    type = "l26"
  }
}

# __generated__ by OpenTofu
resource "proxmox_virtual_environment_container" "tsbox" {
  delete_unreferenced_disks_on_destroy = false
  description                          = ""
  environment_variables                = {}
  hook_script_file_id                  = ""
  migrate                              = false
  node_name                            = "breadbox"
  pool_id                              = null
  protection                           = false
  purge_on_destroy                     = true
  start_on_boot                        = false
  started                              = true
  tags                                 = ["_networking"]
  template                             = false
  timeout_clone                        = 1800
  timeout_create                       = 1800
  timeout_delete                       = 60
  timeout_migrate                      = 1800
  timeout_update                       = 1800
  unprivileged                         = true
  vm_id                                = null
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
    entrypoint = ""
    hostname   = "tsbox"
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
  delete_unreferenced_disks_on_destroy = false
  description                          = ""
  environment_variables                = {}
  hook_script_file_id                  = ""
  migrate                              = false
  node_name                            = "breadbox"
  pool_id                              = null
  protection                           = false
  purge_on_destroy                     = true
  start_on_boot                        = true
  started                              = true
  tags                                 = []
  template                             = false
  timeout_clone                        = 1800
  timeout_create                       = 1800
  timeout_delete                       = 60
  timeout_migrate                      = 1800
  timeout_update                       = 1800
  unprivileged                         = false
  vm_id                                = null
  console {
    enabled   = true
    tty_count = 2
    type      = "tty"
  }
  cpu {
    architecture = "amd64"
    cores        = 2
    limit        = 0
    units        = 0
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
    entrypoint = ""
    hostname   = "gpubox"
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
resource "proxmox_virtual_environment_vm" "networkbox" {
  acpi                                 = true
  bios                                 = "seabios"
  boot_order                           = ["scsi0", "ide2", "net0"]
  delete_unreferenced_disks_on_destroy = true
  description                          = ""
  hook_script_file_id                  = ""
  hotplug                              = null
  keyboard_layout                      = "en-us"
  kvm_arguments                        = ""
  mac_addresses                        = ["00:00:00:00:00:00", "BC:24:11:65:1F:DD", "BC:24:11:AF:17:1F"]
  machine                              = ""
  migrate                              = false
  name                                 = "networkbox"
  network_device = [{
    bridge       = "vmbr0"
    disconnected = false
    enabled      = true
    firewall     = false
    mac_address  = "BC:24:11:65:1F:DD"
    model        = "virtio"
    mtu          = 0
    queues       = 0
    rate_limit   = 0
    trunks       = ""
    vlan_id      = 0
    }, {
    bridge       = "ivmbr"
    disconnected = false
    enabled      = true
    firewall     = false
    mac_address  = "BC:24:11:AF:17:1F"
    model        = "virtio"
    mtu          = 0
    queues       = 0
    rate_limit   = 0
    trunks       = ""
    vlan_id      = 0
  }]
  node_name           = "breadbox"
  on_boot             = true
  pool_id             = ""
  protection          = false
  purge_on_destroy    = true
  reboot              = false
  reboot_after_update = true
  scsi_hardware       = "virtio-scsi-single"
  started             = true
  stop_on_destroy     = false
  tablet_device       = true
  tags                = ["_networking"]
  template            = false
  timeout_clone       = 1800
  timeout_create      = 1800
  timeout_migrate     = 1800
  timeout_reboot      = 1800
  timeout_shutdown_vm = 1800
  timeout_start_vm    = 1800
  timeout_stop_vm     = 300
  vm_id               = 103
  agent {
    enabled = true
    timeout = "15m"
    trim    = false
    type    = "virtio"
  }
  cdrom {
    file_id   = "local:iso/debian-13.6.0-amd64-netinst.iso"
    interface = "ide2"
  }
  cpu {
    affinity     = ""
    architecture = ""
    cores        = 1
    flags        = []
    hotplugged   = 0
    limit        = 0
    numa         = false
    sockets      = 1
    type         = "x86-64-v2-AES"
    units        = 0
  }
  disk {
    aio               = "io_uring"
    backup            = true
    cache             = "none"
    datastore_id      = "local-lvm"
    discard           = "ignore"
    file_format       = "raw"
    file_id           = ""
    import_from       = ""
    interface         = "scsi0"
    iothread          = true
    path_in_datastore = "vm-103-disk-0"
    queues            = 0
    replicate         = true
    serial            = ""
    size              = 8
    ssd               = false
  }
  memory {
    dedicated      = 1024
    floating       = 0
    hugepages      = ""
    keep_hugepages = false
    shared         = 0
  }
  operating_system {
    type = "l26"
  }
  startup {
    down_delay = -1
    order      = 1
    up_delay   = -1
  }
}

# __generated__ by OpenTofu
resource "proxmox_virtual_environment_vm" "homeassistant" {
  acpi                                 = true
  bios                                 = "ovmf"
  boot_order                           = ["scsi0"]
  delete_unreferenced_disks_on_destroy = true
  description                          = ""
  hook_script_file_id                  = ""
  hotplug                              = null
  keyboard_layout                      = "en-us"
  kvm_arguments                        = ""
  mac_addresses                        = ["00:00:00:00:00:00", "BC:24:11:53:0B:F2", "BC:24:11:5E:76:AC", "9E:C8:D2:A2:E9:35", "EA:B7:EA:71:9D:48", "2A:4B:1B:62:B0:80", "32:5D:09:B1:49:7B", "42:16:C4:6A:F1:7D", "AA:F7:36:02:6D:EF", "EE:C4:EC:DD:DD:36", "FA:10:B3:FF:59:37", "FA:79:C6:6D:6D:AB", "C6:ED:3E:E6:26:99"]
  machine                              = "q35"
  migrate                              = false
  name                                 = "homeassistant"
  network_device = [{
    bridge       = "ivmbr"
    disconnected = false
    enabled      = true
    firewall     = false
    mac_address  = "BC:24:11:53:0B:F2"
    model        = "virtio"
    mtu          = 0
    queues       = 0
    rate_limit   = 0
    trunks       = ""
    vlan_id      = 0
    }, {
    bridge       = "vmbr0"
    disconnected = false
    enabled      = true
    firewall     = false
    mac_address  = "BC:24:11:5E:76:AC"
    model        = "virtio"
    mtu          = 0
    queues       = 0
    rate_limit   = 0
    trunks       = ""
    vlan_id      = 0
  }]
  node_name           = "breadbox"
  on_boot             = true
  pool_id             = ""
  protection          = false
  purge_on_destroy    = true
  reboot              = false
  reboot_after_update = true
  scsi_hardware       = "virtio-scsi-single"
  started             = true
  stop_on_destroy     = false
  tablet_device       = true
  tags                = []
  template            = false
  timeout_clone       = 1800
  timeout_create      = 1800
  timeout_migrate     = 1800
  timeout_reboot      = 1800
  timeout_shutdown_vm = 1800
  timeout_start_vm    = 1800
  timeout_stop_vm     = 300
  vm_id               = 101
  agent {
    enabled = true
    timeout = "15m"
    trim    = false
    type    = "virtio"
  }
  cdrom {
    file_id   = "none"
    interface = "ide2"
  }
  cpu {
    affinity     = ""
    architecture = ""
    cores        = 2
    flags        = []
    hotplugged   = 0
    limit        = 0
    numa         = false
    sockets      = 1
    type         = "host"
    units        = 0
  }
  disk {
    aio               = "io_uring"
    backup            = true
    cache             = "none"
    datastore_id      = "local-lvm"
    discard           = "on"
    file_format       = "raw"
    file_id           = ""
    import_from       = ""
    interface         = "scsi0"
    iothread          = true
    path_in_datastore = "vm-101-disk-1"
    queues            = 0
    replicate         = true
    serial            = ""
    size              = 32
    ssd               = true
  }
  efi_disk {
    datastore_id      = "local-lvm"
    file_format       = "raw"
    pre_enrolled_keys = false
    type              = "4m"
  }
  memory {
    dedicated      = 3328
    floating       = 0
    hugepages      = ""
    keep_hugepages = false
    shared         = 0
  }
  operating_system {
    type = "l26"
  }
  startup {
    down_delay = -1
    order      = 10
    up_delay   = -1
  }
  usb {
    host    = "10c4:ea60"
    mapping = ""
    usb3    = false
  }
  usb {
    host    = "8087:0a2a"
    mapping = ""
    usb3    = false
  }
}

# __generated__ by OpenTofu
resource "proxmox_virtual_environment_vm" "dockerbox" {
  acpi                                 = true
  bios                                 = "seabios"
  boot_order                           = ["scsi0", "ide2", "net0"]
  delete_unreferenced_disks_on_destroy = true
  description                          = "scsi1: /dev/Data/media,backup=0,size=1776652M\nscsi2: /dev/Data/datacore,backup=0,size=128G"
  hook_script_file_id                  = ""
  hotplug                              = null
  keyboard_layout                      = "en-us"
  kvm_arguments                        = ""
  mac_addresses                        = ["00:00:00:00:00:00", "BC:24:11:4F:10:65", "BC:24:11:64:40:F0", "00:00:00:00:00:00", "2A:6F:AA:C8:56:97", "EE:C2:F2:9D:41:76", "4E:AC:1C:89:DA:AD", "46:16:26:CE:D8:96", "3E:A5:F6:37:8B:D6", "0A:EE:E8:37:48:0C", "3A:82:EE:49:0D:FF", "92:2A:DD:BA:F1:58", "92:12:0A:89:7A:AA", "96:F4:7C:C6:26:ED", "7E:45:16:81:07:8E", "6E:AC:12:83:D2:47", "4A:91:B5:60:40:81", "A2:96:5E:F7:E7:56", "F6:91:07:D5:78:76", "EA:36:F2:17:30:95", "C2:E4:4A:7D:69:9E", "2A:CA:79:FD:92:04", "B6:55:D6:92:8C:FD", "8E:03:13:EC:FA:ED", "06:0A:83:F7:37:B8", "C2:71:31:56:F1:E1", "FE:84:99:54:B2:65", "1A:49:65:E7:0B:27", "AE:E3:0C:FA:F7:B2", "AA:29:8B:B1:DD:A3", "C6:E9:7D:9C:F9:BF", "4E:76:2E:5C:C8:90", "FE:C9:4A:9A:87:F8"]
  machine                              = ""
  migrate                              = false
  name                                 = "bx-docker"
  network_device = [{
    bridge       = "vmbr0"
    disconnected = false
    enabled      = true
    firewall     = false
    mac_address  = "BC:24:11:4F:10:65"
    model        = "virtio"
    mtu          = 0
    queues       = 0
    rate_limit   = 0
    trunks       = ""
    vlan_id      = 0
    }, {
    bridge       = "ivmbr"
    disconnected = false
    enabled      = true
    firewall     = false
    mac_address  = "BC:24:11:64:40:F0"
    model        = "virtio"
    mtu          = 0
    queues       = 0
    rate_limit   = 0
    trunks       = ""
    vlan_id      = 0
  }]
  node_name           = "breadbox"
  on_boot             = true
  pool_id             = ""
  protection          = false
  purge_on_destroy    = true
  reboot              = false
  reboot_after_update = true
  scsi_hardware       = "virtio-scsi-single"
  started             = true
  stop_on_destroy     = false
  tablet_device       = true
  tags                = []
  template            = false
  timeout_clone       = 1800
  timeout_create      = 1800
  timeout_migrate     = 1800
  timeout_reboot      = 1800
  timeout_shutdown_vm = 1800
  timeout_start_vm    = 1800
  timeout_stop_vm     = 300
  vm_id               = 100
  agent {
    enabled = true
    timeout = "15m"
    trim    = false
    type    = "virtio"
  }
  cdrom {
    file_id   = "none"
    interface = "ide2"
  }
  cpu {
    affinity     = ""
    architecture = ""
    cores        = 4
    flags        = []
    hotplugged   = 0
    limit        = 0
    numa         = false
    sockets      = 1
    type         = "host"
    units        = 0
  }
  disk {
    aio               = "io_uring"
    backup            = true
    cache             = "none"
    datastore_id      = "local-lvm"
    discard           = "on"
    file_format       = "raw"
    file_id           = ""
    import_from       = ""
    interface         = "scsi0"
    iothread          = true
    path_in_datastore = "vm-100-disk-0"
    queues            = 0
    replicate         = true
    serial            = ""
    size              = 64
    ssd               = true
  }
  initialization {
    datastore_id         = "local-lvm"
    file_format          = ""
    interface            = "ide0"
    meta_data_file_id    = ""
    network_data_file_id = ""
    type                 = ""
    upgrade              = true
    user_data_file_id    = ""
    vendor_data_file_id  = ""
    user_account {
      keys     = ["ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOJrGnU9yqE+cHU1xH4ijsvcjhSev10gCCDXs8lNlk7G"]
      password = null # sensitive
      username = "bread"
    }
  }
  memory {
    dedicated      = 16384
    floating       = 0
    hugepages      = ""
    keep_hugepages = false
    shared         = 0
  }
  operating_system {
    type = "l26"
  }
  startup {
    down_delay = -1
    order      = 20
    up_delay   = 30
  }
}
