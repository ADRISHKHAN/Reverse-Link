@echo off
REM Payment Reliability Engine Health Check Script for Windows

echo 🩺 Performing Health Checks...

REM Check Backend API
curl -f -s http://localhost:5000/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Backend API is healthy
) else (
    echo ❌ Backend API is unhealthy
)

REM Check Frontend
curl -f -s http://localhost:3000 >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Frontend is healthy
) else (
    echo ❌ Frontend is unhealthy
)

REM Check AI Service
curl -f -s http://localhost:8000/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ AI Service is healthy
) else (
    echo ❌ AI Service is unhealthy
)

REM Check FX Services
curl -f -s http://localhost:4001/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ FX Services is healthy
) else (
    echo ❌ FX Services is unhealthy
)

REM Check KYC/AML Service
curl -f -s http://localhost:5005/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ KYC/AML Service is healthy
) else (
    echo ❌ KYC/AML Service is unhealthy
)

REM Check Payment Gateways
curl -f -s http://localhost:4000/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Payment Gateways is healthy
) else (
    echo ❌ Payment Gateways is unhealthy
)

REM Check Analytics Dashboard
curl -f -s http://localhost:3001/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Analytics Dashboard is healthy
) else (
    echo ❌ Analytics Dashboard is unhealthy
)

REM Check Docker container status
echo.
echo 📦 Docker Container Status:
docker-compose -f docker-compose.prod.yml ps