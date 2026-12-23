#!/usr/bin/env bash
set -euo pipefail

BACKUP_DIR="/mnt/nfs/db-dumps"
HOST_DIR="$BACKUP_DIR/$(hostname -s)"
RETENTION_DAYS=7
TIMESTAMP=$(date +"%Y%m%d-%H%M%S")

# Ensure NFS mount is active and /opt/db exists
if ! mountpoint -q "$BACKUP_DIR" && ! mountpoint -q /mnt/nfs/appdata; then
  echo "ERROR: NFS mount not active, aborting backup." >&2
  exit 1
fi

if [ ! -d /opt/db ]; then
  echo "No /opt/db directory found, skipping."
  exit 0
fi

mkdir -p "$HOST_DIR"

# Capture currently running containers (excluding periphery so Komodo stays connected)
RUNNING_CONTAINERS=$(docker ps --format '{{.Names}}' | grep -v '^periphery$' || true)

cleanup() {
  if [ -n "$RUNNING_CONTAINERS" ]; then
    echo "Starting containers back up..."
    echo "$RUNNING_CONTAINERS" | xargs -r docker start >/dev/null
  fi
}
trap cleanup EXIT

if [ -n "$RUNNING_CONTAINERS" ]; then
  echo "Stopping containers for clean backup..."
  echo "$RUNNING_CONTAINERS" | xargs -r docker stop -t 30 >/dev/null
fi

echo "Archiving /opt/db to $HOST_DIR/opt-db_${TIMESTAMP}.tar.zst..."
tar --numeric-owner --zstd -cpf "$HOST_DIR/opt-db_${TIMESTAMP}.tar.zst" -C /opt db

# Prune backups older than RETENTION_DAYS
find "$HOST_DIR" -type f -name "opt-db_*.tar.zst" -mtime +"$RETENTION_DAYS" -delete
echo "Backup completed at $(date)."
