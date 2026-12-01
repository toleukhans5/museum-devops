#!/bin/bash

echo "Museum application status:"
docker compose ps

echo ""
echo "Application health check:"
curl -f http://localhost:5000/health

echo ""
echo "Status check completed!"