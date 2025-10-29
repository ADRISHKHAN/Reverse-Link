@echo off
REM Payment Reliability Engine Deployment Script for Windows

echo 🚀 Starting Payment Reliability Engine Deployment...

REM Check if Docker is installed
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker is not installed. Please install Docker first.
    exit /b 1
)

REM Set environment (default to production)
set ENV=%1
if "%ENV%"=="" set ENV=production
echo 🔧 Using environment: %ENV%

REM Copy environment file
if exist ".env.%ENV%" (
    echo 📋 Copying environment file...
    copy ".env.%ENV%" .env >nul
) else (
    echo ⚠️  Environment file .env.%ENV% not found. Using existing .env file or defaults.
)

REM Build and start services
echo 🏗️  Building and starting services...
docker-compose -f docker-compose.prod.yml up -d --build

REM Wait for services to start
echo ⏳ Waiting for services to start...
timeout /t 30 /nobreak >nul

REM Check service status
echo 🔍 Checking service status...
docker-compose -f docker-compose.prod.yml ps

REM Health checks
echo 🩺 Performing health checks...

REM Check backend health
curl -f http://localhost:5000/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Backend service is healthy
) else (
    echo ❌ Backend service health check failed
)

REM Check frontend health
curl -f http://localhost:3000 >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Frontend service is healthy
) else (
    echo ❌ Frontend service health check failed
)

REM Check AI service health
curl -f http://localhost:8000/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ AI service is healthy
) else (
    echo ❌ AI service health check failed
)

echo 🎉 Deployment completed!
echo 🌐 Access your application at:
echo    Frontend: http://localhost:3000
echo    Backend API: http://localhost:5000
echo    AI Service: http://localhost:8000