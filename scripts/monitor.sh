#!/bin/bash

echo "===== MUSEUM SYSTEM MONITORING ====="

echo ""
echo "1. Container status:"
docker compose ps

echo ""
echo "2. CPU and RAM usage:"
docker stats --no-stream museum_app museum_db

echo ""
echo "3. Application health:"
if curl -fsS http://localhost:5000/health; then
    echo ""
    echo "Application is HEALTHY"
else
    echo "Application is UNHEALTHY"
    exit 1
fi

echo ""
echo "===== MONITORING COMPLETED ====="