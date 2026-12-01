#!/bin/bash
set -e

BACKUP_FILE=$(ls -1t backups/*.sql | head -n 1)

if [ ! -f "$BACKUP_FILE" ]; then
    echo "Backup file not found!"
    exit 1
fi

echo "Using backup: $BACKUP_FILE"

echo "Creating test database..."

docker compose exec -T db sh -c 'dropdb -U "$POSTGRES_USER" --if-exists museum_restore_test'
docker compose exec -T db sh -c 'createdb -U "$POSTGRES_USER" museum_restore_test'

echo "Restoring database..."

docker compose exec -T db sh -c 'psql -U "$POSTGRES_USER" -d museum_restore_test' < "$BACKUP_FILE"

echo "Checking restored data..."

docker compose exec -T db sh -c 'psql -U "$POSTGRES_USER" -d museum_restore_test -c "SELECT id, name, inventory_number FROM exhibits;"'

echo "Restore completed successfully!"