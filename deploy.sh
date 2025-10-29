#!/bin/bash

# Payment Reliability Engine Deployment Script

echo "🚀 Starting Payment Reliability Engine Deployment..."

# Check if Docker is installed
if ! command -v docker &> /dev/null
then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

# Check if Docker Compose is installed
if ! command -v docker-compose &> /dev/null
then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

# Set environment (default to production)
ENV=${1:-production}
echo "🔧 Using environment: $ENV"

# Copy environment file
if [ -f ".env.$ENV" ]; then
    echo "📋 Copying environment file..."
    cp ".env.$ENV" .env
else
    echo "⚠️  Environment file .env.$ENV not found. Using existing .env file or defaults."
fi

# Build and start services
echo "🏗️  Building and starting services..."
docker-compose -f docker-compose.prod.yml up -d --build

# Wait for services to start
echo "⏳ Waiting for services to start..."
sleep 30

# Check service status
echo "🔍 Checking service status..."
docker-compose -f docker-compose.prod.yml ps

# Health checks
echo "🩺 Performing health checks..."

# Check backend health
if curl -f http://localhost:5000/health > /dev/null 2>&1; then
    echo "✅ Backend service is healthy"
else
    echo "❌ Backend service health check failed"
fi

# Check frontend health
if curl -f http://localhost:3000 > /dev/null 2>&1; then
    echo "✅ Frontend service is healthy"
else
    echo "❌ Frontend service health check failed"
fi

# Check AI service health
if curl -f http://localhost:8000/health > /dev/null 2>&1; then
    echo "✅ AI service is healthy"
else
    echo "❌ AI service health check failed"
fi

echo "🎉 Deployment completed!"
echo "🌐 Access your application at:"
echo "   Frontend: http://localhost:3000"
echo "   Backend API: http://localhost:5000"
echo "   AI Service: http://localhost:8000"