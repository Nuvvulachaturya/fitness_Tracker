@echo off
echo 🚀 Complete Fitness Tracker Kubernetes Deployment
echo =================================================

echo.
echo 🧹 Step 1: Cleaning up existing resources
echo ==========================================

echo Deleting any existing fitness-related resources...
kubectl delete namespace fitness-app --ignore-not-found=true
kubectl delete deployment --all --ignore-not-found=true
kubectl delete service --all --ignore-not-found=true

echo.
echo 🏗️ Step 2: Deploying Complete Fitness Tracker Application
echo =========================================================

echo Deploying the full fitness tracker with frontend, backend, and database...
cd frontend\fitness-tracker-frontend
kubectl apply -f fullstack-deployment.yaml -n fitness-app

echo.
echo ⏳ Step 3: Waiting for deployment to be ready
echo =============================================

echo Waiting for pods to start (this may take 2-3 minutes)...
timeout /t 30 /nobreak >nul

echo Checking pod status...
kubectl get pods -n fitness-app

echo.
echo 🔍 Step 4: Checking deployment details
echo ====================================

echo Getting service information...
kubectl get services -n fitness-app

echo.
echo Getting deployment information...
kubectl get deployments -n fitness-app

echo.
echo 🌐 Step 5: Starting port forwarding
echo ==================================

echo Starting port forwarding for frontend...
start "Fitness Tracker Frontend" kubectl port-forward -n fitness-app svc/fitness-frontend-service 3000:80

echo Waiting 5 seconds...
timeout /t 5 /nobreak >nul

echo Starting port forwarding for backend...
start "Fitness Tracker Backend" kubectl port-forward -n fitness-app svc/fitness-backend-service 8081:8081

echo.
echo ✅ Step 6: Access Information
echo ============================

echo.
echo 🎉 Your Fitness Tracker is now deployed and accessible!
echo.
echo 📱 Frontend Application:
echo    URL: http://localhost:3000
echo    Description: Complete fitness tracker web interface
echo.
echo 🔌 Backend API:
echo    URL: http://localhost:8081/api
echo    Health Check: http://localhost:8081/actuator/health
echo.
echo 🗄️ Database:
echo    MySQL: Automatically managed by Kubernetes
echo.
echo 📋 Available API Endpoints:
echo    POST /api/users/register
echo    POST /api/users/login
echo    GET  /api/users/profile
echo    GET  /api/workout-logs
echo    POST /api/workout-logs
echo    GET  /api/goals
echo    POST /api/goals

echo.
echo 🔍 To check status anytime:
echo    kubectl get pods -n fitness-app
echo.
echo 🧹 To clean up:
echo    kubectl delete namespace fitness-app

echo.
echo ✅ Deployment complete! Open http://localhost:3000 in your browser.
pause