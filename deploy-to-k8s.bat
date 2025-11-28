@echo off
REM Fitness Tracker - Kubernetes Deployment Script for Windows
REM This script builds Docker images and deploys to Kubernetes

echo 🚀 Starting Fitness Tracker Kubernetes Deployment

REM Check if Docker is running
docker info >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker is not running. Please start Docker and try again.
    pause
    exit /b 1
)

REM Check if kubectl is configured
kubectl cluster-info >nul 2>&1
if errorlevel 1 (
    echo ❌ kubectl is not configured or no cluster connection.
    pause
    exit /b 1
)

echo 📦 Building Backend Docker Image...
cd backend\fitness-tracker-backend
docker build -t nuvvulachaturya/fitness-backend:v1 .
echo ✅ Backend image built successfully

echo 📦 Building Frontend Docker Image...
cd ..\..\frontend\fitness-tracker-frontend
docker build -t nuvvulachaturya/fitness-frontend:v1 .
echo ✅ Frontend image built successfully

echo 🏷️ Tagging images for registry...
docker tag nuvvulachaturya/fitness-backend:v1 nuvvulachaturya/fitness-backend:latest
docker tag nuvvulachaturya/fitness-frontend:v1 nuvvulachaturya/fitness-frontend:latest

echo 📤 Pushing images to Docker Hub...
docker push nuvvulachaturya/fitness-backend:v1
docker push nuvvulachaturya/fitness-backend:latest
docker push nuvvulachaturya/fitness-frontend:v1
docker push nuvvulachaturya/fitness-frontend:latest

echo ✅ Images pushed to registry successfully

echo 🔧 Creating Kubernetes namespace...
kubectl create namespace fitness-app --dry-run=client -o yaml | kubectl apply -f -

echo 🚀 Deploying to Kubernetes...
kubectl apply -f frontend/fitness-tracker-frontend/fullstack-deployment.yaml -n fitness-app

echo ⏳ Waiting for deployments to be ready...
kubectl wait --for=condition=available --timeout=300s deployment/fitness-backend -n fitness-app
kubectl wait --for=condition=available --timeout=300s deployment/fitness-frontend -n fitness-app

echo 🎉 Deployment completed successfully!

echo 📊 Getting deployment status...
kubectl get pods -n fitness-app
kubectl get services -n fitness-app

echo 🌐 To access the application:
echo Frontend: kubectl port-forward -n fitness-app svc/fitness-frontend-service 3000:80
echo Backend: kubectl port-forward -n fitness-app svc/fitness-backend-service 8081:8081

echo ✅ All done! Your Fitness Tracker is now running on Kubernetes!
pause