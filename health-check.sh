#!/bin/bash

# Payment Reliability Engine Health Check Script

echo "🩺 Performing Health Checks..."

# Services to check
SERVICES=(
    "http://localhost:5000/health:Backend API"
    "http://localhost:3000:Frontend"
    "http://localhost:8000/health:AI Service"
    "http://localhost:4001/health:FX Services"
    "http://localhost:5005/health:KYC/AML Service"
    "http://localhost:4000/health:Payment Gateways"
    "http://localhost:3001/health:Analytics Dashboard"
)

# Check each service
for service in "${SERVICES[@]}"; do
    URL="${service%%:*}"
    NAME="${service#*:}"
    
    if curl -f -s "$URL" > /dev/null 2>&1; then
        echo "✅ $NAME is healthy"
    else
        echo "❌ $NAME is unhealthy"
    fi
done

# Check Docker container status
echo -e "\n📦 Docker Container Status:"
docker-compose -f docker-compose.prod.yml ps

echo -e "\n📋 Memory and CPU Usage:"
docker stats --no-stream