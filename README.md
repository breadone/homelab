# Homelab IaC

Source of truth repo for my homelab, composed in three sections: infrastructure provisioning with Terraform (OpenTofu), OS-level configuration with Ansible, and Docker stack management with Komodo.

## Architecture

1. Terraform (OpenTofu)\
Manages all VMs, LXCs, network bridges, and various other hardware peripherals in the physical server. Managed through the `tofu/` folder, the terraform workflow runs whenever the `tofu` folder changes.

2. Ansible\
Handles OS level configuration including installing a baseline set of packages, CA certificate and SSH key management, as well as role-specific tasks such as CUDA setup, Docker installation, nftables configuration, and more. No on-push workflow exists as it can be potentially dangerous, the ansible action will only run on manual workflow dispatch.

3. Komodo\
Komodo is an open-source Docker management plane. The functionality that benefits the homelab the most is the declarative Resource Sync, which reads a toml file from a Git repository that defines the stacks' configuration. The `stacks` workflow runs whenever the `stacks` folder changes, executing a resource sync on Komodo which syncs any new changes from Git.

## CI/CD & Authentication

A small note on authentication in CI/CD pipelines, my homelab by design has no open internet-facing ports, instead relying entirely on Tailscale for external access. This greatly reduces the attack surface but in turn requires any Github Workflow to utilise OAuth to create an ephemeral node within the Tailnet in order to access the Proxmox node and any VMs. This node is created with least privileges in mind, allowing only ssh access to the `192.168.213.0/24` subnet that my homelab uses.

A similar story with Terraform, I've chosen to store the tfstate files in S3, which necessitates authentication to AWS to read from. Instead of using long lived access keys, the Workflow authenticates via OIDC and assumes a scoped role to access the bucket.

<!--## Networking

Personally my favourite part! The networking is backed by a virtual Linux bridge in Proxmox, which essentially acts as a virtual network switch that all VMs "plug into". The Technitium handles DNS and DHCP, giving all VMs a domain name from their hostname. -->