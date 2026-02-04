#!/bin/bash
set -e

echo "Configuring pg_hba.conf for replication..."

cat <<EOF >> "$PGDATA/pg_hba.conf"
host    replication     replicator      0.0.0.0/0       md5
EOF
