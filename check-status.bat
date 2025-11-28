@echo off
REM Check the status of Fitness Tracker Kubernetes deployment

echo 🔍 Checking Fitness Tracker Kubernetes deployment status...

kubectl get namespace fitness-app 2>nul
if errorlevel 1 (
    echo ⚠️ Namespace 'fitness-app' does not exist. Run deployment first.
    pause
    exit /b 1
)

echo.
echo 📊 Pods status:
kubectl get pods -n fitness-app

echo.
echo 🔗 Services status:
kubectl get services -n fitness-app

echo.
echo 📈 Deployments status:
kubectl get deployments -n fitness-app

echo.
echo 💾 Persistent Volumes:
kubectl get pvc -n fitness-app

echo.
echo 🌐 Access URLs:
echo - Frontend Service: fitness-frontend-service
echo - Backend Service: fitness-backend-service
echo - MySQL Service: fitness-mysql-service

echo.
echo 📝 To view logs:
echo kubectl logs -f deployment/fitness-backend -n fitness-app
echo kubectl logs -f deployment/fitness-frontend -n fitness-app

echo.
echo 🚀 To port-forward for local access:
echo Frontend: kubectl port-forward -n fitness-app svc/fitness-frontend-service 3000:80
echo Backend: kubectl port-forward -n fitness-app svc/fitness-backend-service 8081:8081

pause