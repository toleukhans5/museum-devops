#!/bin/bash
set -e

mkdir -p backups

BACKUP_FILE="backups/museum_$(date +%Y%m%d_%H%M%S).sql"

echo "Creating PostgreSQL backup..."

docker compose exec -T db sh -c 'pg_dump -U "$POSTGRES_USER" "$POSTGRES_DB"' > "$BACKUP_FILE"

if [ -s "$BACKUP_FILE" ]; then
    echo "Backup created successfully!"
    echo "File: $BACKUP_FILE"
    ls -lh "$BACKUP_FILE"
else
    echo "Backup failed!"
    exit 1
fi