#!/bin/bash
set -e

echo "Starting Museum application deployment..."

docker compose up -d --build

echo "Checking containers..."
docker compose ps

echo "Deployment completed successfully!"