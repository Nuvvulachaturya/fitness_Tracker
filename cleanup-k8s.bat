@echo off
REM Clean up Fitness Tracker Kubernetes deployment

echo 🧹 Cleaning up Fitness Tracker Kubernetes deployment...

echo ⚠️ This will delete all resources in the fitness-app namespace.
set /p confirm="Are you sure you want to continue? (y/N): "

if /i not "%confirm%"=="y" (
    echo Operation cancelled.
    pause
    exit /b 0
)

echo 🗑️ Deleting deployments, services, and other resources...
kubectl delete -f fullstack-deployment.yaml -n fitness-app --ignore-not-found=true

echo 🗑️ Deleting persistent volume claim...
kubectl delete pvc mysql-pvc -n fitness-app --ignore-not-found=true

echo 🗑️ Deleting namespace...
kubectl delete namespace fitness-app --ignore-not-found=true

echo ✅ Cleanup completed successfully!

pause