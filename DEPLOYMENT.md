# Payment Reliability Engine Deployment Guide

## 🚀 Overview

This guide provides instructions for deploying the Payment Reliability Engine to various hosting environments. The application is designed to be deployed using Docker and Docker Compose for easy scalability and management.

## 📋 Prerequisites

Before deploying, ensure you have the following installed:

- Docker v20.10+
- Docker Compose v1.29+
- At least 4GB RAM and 2 CPU cores
- 10GB free disk space

## 🛠️ Deployment Options

### 1. Docker Compose Deployment (Recommended)

#### Production Deployment

```bash
# Deploy to production
./deploy.sh production

# Or on Windows
deploy.bat production
```

#### Staging Deployment

```bash
# Deploy to staging
./deploy.sh staging

# Or on Windows
deploy.bat staging
```

### 2. Manual Docker Deployment

```bash
# Build and start all services
docker-compose -f docker-compose.prod.yml up -d

# View logs
docker-compose -f docker-compose.prod.yml logs -f

# Stop services
docker-compose -f docker-compose.prod.yml down
```

### 3. Individual Service Deployment

Each service can be deployed independently:

```bash
# Backend API
cd backend && docker build -t pre-backend . && docker run -p 5000:5000 pre-backend

# Frontend
cd frontend && docker build -t pre-frontend . && docker run -p 3000:3000 pre-frontend

# AI Service
cd ai-service && docker build -t pre-ai-service . && docker run -p 8000:8000 pre-ai-service
```

## ⚙️ Environment Configuration

### Environment Files

Create the appropriate environment file for your deployment:

- `.env.production` - Production environment variables
- `.env.staging` - Staging environment variables
- `.env.development` - Development environment variables

### Required Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `NODE_ENV` | Environment (production/staging/development) | development |
| `PORT` | Server port | 5000 |
| `MONGODB_URI` | MongoDB connection string | mongodb://localhost:27017/paymentengine |
| `JWT_SECRET` | Secret for JWT token signing | fallback_secret |
| `ENCRYPTION_KEY` | Key for AES-256 encryption | auto-generated |
| `FRONTEND_URL` | Frontend application URL | http://localhost:3000 |

## 🔐 Security Configuration

### SSL/TLS Setup

To enable HTTPS, set the following environment variables:

```env
SSL_ENABLED=true
SSL_KEY_PATH=/path/to/private.key
SSL_CERT_PATH=/path/to/certificate.crt
```

### Secret Management

Never commit secrets to version control. Use environment variables or secret management systems:

```bash
# Using Docker secrets
echo "your_jwt_secret" | docker secret create jwt_secret -
```

## 📊 Monitoring and Logging

### Health Checks

Each service exposes a health check endpoint:

- Backend: `GET /health`
- AI Service: `GET /health`
- FX Services: `GET /health`
- KYC/AML Service: `GET /health`
- Payment Gateways: `GET /health`

### Log Management

Logs are written to:

- Backend: `/app/logs/`
- AI Service: Console output
- Other services: Docker logs

View logs with:

```bash
# View all service logs
docker-compose -f docker-compose.prod.yml logs -f

# View specific service logs
docker-compose -f docker-compose.prod.yml logs -f backend
```

## 🔄 CI/CD Integration

### GitHub Actions Example

```yaml
name: Deploy to Production
on:
  push:
    branches: [ main ]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Deploy
        run: ./deploy.sh production
        env:
          JWT_SECRET: ${{ secrets.JWT_SECRET }}
          ENCRYPTION_KEY: ${{ secrets.ENCRYPTION_KEY }}
```

### Jenkins Pipeline Example

```groovy
pipeline {
    agent any
    stages {
        stage('Deploy') {
            steps {
                sh './deploy.sh production'
            }
        }
    }
}
```

## 📈 Scaling

### Horizontal Scaling

Scale individual services:

```bash
# Scale backend to 3 instances
docker-compose -f docker-compose.prod.yml up -d --scale backend=3
```

### Load Balancing

For production deployments, use a reverse proxy like NGINX:

```nginx
upstream backend {
    server backend1:5000;
    server backend2:5000;
    server backend3:5000;
}

server {
    listen 80;
    location / {
        proxy_pass http://backend;
    }
}
```

## 🛡️ Backup and Recovery

### MongoDB Backup

```bash
# Create backup
docker exec pre-mongodb-prod mongodump --out /backup

# Restore backup
docker exec pre-mongodb-prod mongorestore /backup
```

### Configuration Backup

Regularly backup:

- Environment files
- SSL certificates
- Database backups
- Application logs

## 🆘 Troubleshooting

### Common Issues

1. **Port Conflicts**
   ```bash
   # Check used ports
   netstat -tulpn | grep :5000
   
   # Kill conflicting processes
   kill -9 <PID>
   ```

2. **Database Connection Issues**
   ```bash
   # Check MongoDB status
   docker-compose -f docker-compose.prod.yml logs mongodb
   
   # Restart database
   docker-compose -f docker-compose.prod.yml restart mongodb
   ```

3. **Insufficient Resources**
   ```bash
   # Check Docker resource usage
   docker stats
   
   # Increase Docker resources in Docker Desktop settings
   ```

### Health Check Failures

If health checks fail:

1. Check service logs
2. Verify environment variables
3. Ensure dependencies are running
4. Restart failing services

## 📞 Support

For deployment issues, contact:

- **Developer**: Adrish Khan
- **Email**: [your-email@example.com]
- **GitHub**: [your-github-repo]

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.