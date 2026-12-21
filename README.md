# Homelab Infrastructure as Code

Declarative infrastructure, configuration management, and GitOps application delivery for my Proxmox homelab (`breadbox`).

## Architecture

The stack is split into three layers so infrastructure changes, base OS configuration, and container deployments can move at their own pace:

1. **Provisioning (`tofu/`) — OpenTofu (Terraform)**
   - Manages Proxmox VMs, LXC containers, Linux network bridges (`vmbr0`, `ivmbr`), cloud-init snippets, and base Debian 13 images via the `bpg/proxmox` provider.
   - Remote state is stored in Amazon S3 with native S3 lockfiles (`use_lockfile = true`) and OpenTofu client-side AES-GCM encryption.
2. **Configuration Management (`ansible/`) — Ansible**
   - Discovers hosts dynamically from Proxmox tags and resolves guest IPs via `qemu-guest-agent`.
   - Configures baseline OS settings, SSH keys, NFS mounts from the centralised storage server, Docker Engine, Komodo Core, and outbound Komodo Periphery agents.
   - Secrets are encrypted at rest with `ansible-vault`.
3. **Application GitOps (`komodo/` & `stacks/`) — Komodo**
   - **Komodo Core** runs on a dedicated controller VM backed by FerretDB and PostgreSQL.
   - **Komodo Periphery** runs natively on Docker hosts and dials out to Core using PKI key pinning.
   - Stacks follow a branch promotion workflow: changes land on `env-staging` first before merging to `main`.

## Storage & Backup Strategy

- **Stateful bulk data & app configs** live on centralized NFS shares served by `storagebox`.
- **Databases & search indices** (PostgreSQL, FerretDB, Elasticsearch) run on local NVMe storage inside each VM to avoid NFS locking/fsync issues, with scheduled dumps written back to the NFS share.
- Because compute VMs and LXCs are reproducible from code, backups focus on `storagebox` and core stateful appliances (`homeassistant`, `networkbox`).

## CI/CD Pipeline

Infrastructure changes in `tofu/**` are automated via GitHub Actions:
- **Pull Requests:** Authenticates to AWS via GitHub OIDC (using immutable subject claims) and joins the tailnet via an ephemeral `tag:ci` OAuth node to run `tofu plan` against the internal Proxmox host.
- **Merges to `main`:** Automatically runs `tofu apply`.

## Repository Layout

```text
.
├── .github/workflows/   # CI/CD workflows (OpenTofu plan/apply over Tailscale + AWS OIDC)
├── ansible/
│   ├── inventory/       # Proxmox dynamic inventory + group_vars (including ansible-vault)
│   ├── playbooks/       # Entrypoint playbooks (site.yml)
│   └── roles/           # common, docker (with Periphery), komodo_core, etc
├── komodo/              # Declarative ResourceSync definitions (resources.toml)
├── stacks/              # Docker Compose stacks deployed to staging/prod
└── tofu/                # Proxmox VMs, LXCs, networking, cloud-init snippets, and S3 backend
