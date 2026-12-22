resource "proxmox_hardware_mapping_pci" "gtx1070" {
  name    = "gtx1070"
  comment = "ASUS NVIDIA GTX 1070 for gpubox-vm"

  map = [
    {
      node         = "breadbox"
      path         = "0000:01:00.0"
      id           = "10de:1b81"
      subsystem_id = "1043:85a0"
      iommu_group  = 12
      comment      = "GeForce GTX 1070"
    },
    {
      node         = "breadbox"
      path         = "0000:01:00.1"
      id           = "10de:10f0"
      subsystem_id = "1043:85a0"
      iommu_group  = 12
      comment      = "GP104 High Definition Audio Controller"
    }
  ]
}
