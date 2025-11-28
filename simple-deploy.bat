@echo off
echo 🚀 Simple Fitness Tracker Deployment (No Docker Build Required)
echo ===============================================================

echo.
echo 🧹 Step 1: Cleaning up any existing resources
echo ============================================

kubectl delete namespace fitness-app --ignore-not-found=true
kubectl delete deployment --all --ignore-not-found=true
kubectl delete service --all --ignore-not-found=true

echo.
echo 🏗️ Step 2: Deploying with public images
echo ========================================

echo Using public Docker images that are readily available...
kubectl apply -f simple-deployment.yaml

echo.
echo ⏳ Step 3: Waiting for deployment
echo =================================

echo Waiting for pods to initialize...
timeout /t 45 /nobreak >nul

echo Current pod status:
kubectl get pods -n fitness-app

echo.
echo 🔍 Step 4: Checking services
echo ============================

kubectl get services -n fitness-app

echo.
echo 🚀 Step 5: Starting port forwarding
echo ==================================

echo Starting frontend access...
start "Fitness Tracker Frontend" kubectl port-forward -n fitness-app svc/fitness-frontend-service 3000:80

echo Waiting 3 seconds...
timeout /t 3 /nobreak >nul

echo Starting backend access...
start "Fitness Tracker Backend" kubectl port-forward -n fitness-app svc/fitness-backend-service 8081:8080

echo.
echo ✅ Step 6: Access Information
echo =============================

echo.
echo 🎉 Simple deployment complete!
echo.
echo 🌐 Access your application:
echo    Frontend: http://localhost:3000
echo    Backend API: http://localhost:8081
echo.
echo ⚠️ Note: This uses placeholder applications (nginx and springboot)
echo    Your actual fitness tracker code needs to be built into Docker images
echo    and deployed with the original fullstack-deployment.yaml
echo.
echo 📋 To see what's running:
echo    kubectl get pods -n fitness-app
echo.
echo 🧹 To clean up:
echo    kubectl delete namespace fitness-app

echo.
pause