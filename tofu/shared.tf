resource "proxmox_virtual_environment_download_file" "debian_13_lxc" {
  content_type = "vztmpl"
  datastore_id = "local"
  node_name    = var.node_name
  overwrite_unmanaged = true
  url          = "http://download.proxmox.com/images/system/debian-13-standard_13.6-1_amd64.tar.zst"
}

resource "proxmox_virtual_environment_download_file" "debian_13_cloudimg" {
  content_type = "iso"
  datastore_id = "local"
  node_name    = var.node_name
  url          = "https://cloud.debian.org/images/cloud/trixie/latest/debian-13-genericcloud-amd64.qcow2"
  file_name    = "debian-13-genericcloud-amd64.img"
}

resource "proxmox_virtual_environment_file" "debian_cloud_init_snippet" {
  content_type = "snippets"
  datastore_id = "local"
  node_name    = var.node_name

  source_raw {
    file_name = "debian-qemu-agent.yaml"
    data      = <<-EOF
      #cloud-config
      package_update: true
      packages:
        - qemu-guest-agent
      runcmd:
        - systemctl enable --now qemu-guest-agent
        - networkctl reconfigure eth0
    EOF
  }
}

variable "node_name" {
  default = "breadbox"
}

variable "user_bread" {
  type = object({
        keys     = list(string)
        username = string
    })

    default = {
      username = "bread"
      keys = [
        # do not add new keys here! these should be handled via ansible. this is just an initial bootstrap key
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOJrGnU9yqE+cHU1xH4ijsvcjhSev10gCCDXs8lNlk7G"
        ]
    }
}