@echo off
echo 🔍 Debugging Kubernetes Deployment Issues

echo.
echo 1️⃣ Checking if Docker Desktop Kubernetes is enabled...
docker info | findstr "Kubernetes"
if errorlevel 1 (
    echo ❌ Kubernetes is not enabled in Docker Desktop
    echo    - Open Docker Desktop Settings
    echo    - Go to 'Kubernetes' tab
    echo    - Enable 'Enable Kubernetes'
    echo    - Click 'Apply & Restart'
    pause
    exit /b 1
)
echo ✅ Kubernetes is enabled

echo.
echo 2️⃣ Checking kubectl connection...
kubectl cluster-info
if errorlevel 1 (
    echo ❌ kubectl cannot connect to Kubernetes cluster
    pause
    exit /b 1
)
echo ✅ kubectl is connected

echo.
echo 3️⃣ Checking current pods in all namespaces...
kubectl get pods --all-namespaces

echo.
echo 4️⃣ Checking fitness-app namespace...
kubectl get namespace fitness-app
if errorlevel 1 (
    echo ⚠️ fitness-app namespace does not exist yet
    echo    Run: deploy-to-k8s.bat
    echo    This will create the namespace and deploy everything
) else (
    echo ✅ fitness-app namespace exists
    echo.
    echo Pods in fitness-app namespace:
    kubectl get pods -n fitness-app
)

echo.
echo 5️⃣ Quick deployment test (creates a simple pod)...
echo Creating a test deployment to verify everything works...

kubectl create deployment test-nginx --image=nginx:latest --namespace=fitness-app --dry-run=client -o yaml | kubectl apply -f -

echo Waiting 5 seconds for pod to start...
timeout /t 5 /nobreak >nul

echo Current pods:
kubectl get pods -n fitness-app

echo.
echo 🧹 Cleaning up test deployment...
kubectl delete deployment test-nginx -n fitness-app --ignore-not-found=true

echo.
echo If you still don't see pods, run: deploy-to-k8s.bat
echo This will build images and deploy the full application.

pause