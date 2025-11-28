@echo off
echo 🚀 Fitness Tracker - Quick Access Script
echo ========================================

echo.
echo This script will help you access your Fitness Tracker application
echo that is deployed on Kubernetes.

echo.
echo Choose an option:
echo [1] Start Frontend (React App) - http://localhost:3000
echo [2] Start Backend API - http://localhost:8081
echo [3] Start Both Frontend and Backend
echo [4] Show All Available Links
echo [5] Check Deployment Status
echo [6] Exit

:choice
set /p choice="Enter your choice (1-6): "

if "%choice%"=="1" goto frontend
if "%choice%"=="2" goto backend
if "%choice%"=="3" goto both
if "%choice%"=="4" goto links
if "%choice%"=="5" goto status
if "%choice%"=="6" goto exit
goto choice

:frontend
echo.
echo 🌐 Starting Frontend access...
echo This will start port forwarding for the React frontend
echo Then you can open: http://localhost:3000
echo.
echo Press Ctrl+C to stop the port forwarding when done.
echo.
kubectl port-forward -n fitness-app svc/fitness-frontend-service 3000:80
goto end

:backend
echo.
echo 🔌 Starting Backend API access...
echo This will start port forwarding for the Spring Boot backend
echo API Base URL: http://localhost:8081/api
echo Health Check: http://localhost:8081/actuator/health
echo.
echo Press Ctrl+C to stop the port forwarding when done.
echo.
kubectl port-forward -n fitness-app svc/fitness-backend-service 8081:8081
goto end

:both
echo.
echo 🚀 Starting Both Frontend and Backend...
echo.
echo Frontend will be available at: http://localhost:3000
echo Backend API will be available at: http://localhost:8081/api
echo.
echo ⚠️ NOTE: You need to run these commands in separate command prompt windows
echo        because both commands will keep running.
echo.
echo Opening port forwarding for frontend...
start "Frontend - Fitness Tracker" kubectl port-forward -n fitness-app svc/fitness-frontend-service 3000:80
echo.
echo Opening port forwarding for backend...
start "Backend API - Fitness Tracker" kubectl port-forward -n fitness-app svc/fitness-backend-service 8081:8081
echo.
echo ✅ Both services are starting in separate windows!
echo.
echo 📱 Access your application:
echo    Frontend: http://localhost:3000
echo    Backend:  http://localhost:8081/api
goto end

:links
echo.
echo 🔗 All Available Access Links:
echo ================================
echo.
echo 🌐 Frontend (React App):
echo    http://localhost:3000
echo.
echo 🔌 Backend API:
echo    Base URL: http://localhost:8081/api
echo    Health:   http://localhost:8081/actuator/health
echo.
echo 🗄️ Database:
echo    MySQL: localhost:3306 (if port-forwarded)
echo.
echo 📋 Common API Endpoints:
echo    POST /api/users/register
echo    POST /api/users/login
echo    GET  /api/users/profile
echo    GET  /api/workout-logs
echo    POST /api/workout-logs
echo    GET  /api/goals
echo    POST /api/goals
goto end

:status
echo.
echo 📊 Checking deployment status...
kubectl get pods -n fitness-app
echo.
kubectl get services -n fitness-app
echo.
kubectl get deployments -n fitness-app
echo.
echo 🔍 To see detailed pod information:
echo kubectl describe pods -n fitness-app
echo.
echo 📝 To see logs:
echo kubectl logs -f deployment/fitness-backend -n fitness-app
echo kubectl logs -f deployment/fitness-frontend -n fitness-app
goto end

:exit
echo.
echo 👋 Goodbye!
exit /b 0

:end
echo.
pause