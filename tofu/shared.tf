resource "proxmox_virtual_environment_download_file" "debian_13_lxc" {
  content_type = "vztmpl"
  datastore_id = "local"
  node_name    = "breadbox"
  overwrite_unmanaged = true
  url          = "http://download.proxmox.com/images/system/debian-13-standard_13.6-1_amd64.tar.zst"
}

resource "proxmox_virtual_environment_download_file" "debian_13_cloudimg" {
  content_type = "iso"
  datastore_id = "local"
  node_name    = "breadbox"
  url          = "https://cloud.debian.org/images/cloud/trixie/latest/debian-13-genericcloud-amd64.qcow2"
  file_name    = "debian-13-genericcloud-amd64.img"
}
