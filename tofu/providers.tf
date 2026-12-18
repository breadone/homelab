terraform {
  required_version = ">= 1.8.0"
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.126.0"
    }
  }

  backend "s3" {
    bucket       = var.backend_bucket_name
    key          = "hl4/terraform.tfstate"
    region       = "ap-southeast-6"
    encrypt      = true
    use_lockfile = true
  }

  encryption {
    key_provider "pbkdf2" "main" {
      passphrase = var.state_encryption_passphrase
    }

    method "aes_gcm" "main" {
      keys = key_provider.pbkdf2.main
    }

    state {
      method   = method.aes_gcm.main
      enforced = true
    }

    plan {
      method   = method.aes_gcm.main
      enforced = true
    }
  }
}

variable "backend_bucket_name" {
  type = string
}

variable "state_encryption_passphrase" {
  type      = string
  sensitive = true
}

variable "proxmox_endpoint" {
  type    = string
  default = "https://192.168.88.5:8006"
}

variable "proxmox_api_token" {
  type      = string
  sensitive = true
}

variable "pveadmin_user" {
  type = string
  sensitive = true
}

variable "pveadmin_password" {
  type = string
  sensitive = true
}

provider "proxmox" {
  endpoint  = var.proxmox_endpoint
  api_token = var.proxmox_api_token
  insecure  = true

  ssh {
    agent    = true
    username = var.pveadmin_user
    password = var.pveadmin_password
  }
}
