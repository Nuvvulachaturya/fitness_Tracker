@echo off
echo 🔍 Analyzing Your Current Kubernetes Setup

echo.
echo 📊 Current Pods:
kubectl get pods --all-namespaces | findstr "nginx\|travel\|fitness"

echo.
echo 🔗 Checking services in all namespaces:
kubectl get services --all-namespaces

echo.
echo 🏢 Checking all namespaces:
kubectl get namespaces

echo.
echo 🔍 Looking for your specific pods:
echo.

REM Check for travel-frontend pod
for /f "tokens=1,2,3" %%a in ('kubectl get pods --all-namespaces ^| findstr "travel-frontend"') do (
    set NAMESPACE=%%a
    set POD_NAME=%%b
    set STATUS=%%c
    echo Found travel-frontend pod:
    echo   Namespace: !NAMESPACE!
    echo   Pod Name: !POD_NAME!
    echo   Status: !STATUS!
    
    REM Get service for this namespace
    echo.
    echo Services in !NAMESPACE! namespace:
    kubectl get services -n !NAMESPACE!
    
    REM Try to find the service that exposes this frontend
    echo.
    echo Port forwarding options for !POD_NAME!:
    kubectl get svc -n !NAMESPACE!
    
    goto :found_travel
)

:found_travel
echo.
echo 🌐 Try these port-forwarding commands based on what we found:

echo Method 1 - Direct pod port-forward:
echo kubectl port-forward -n NAMESPACE_NAME travel-frontend-b8b55945-7hqdg 3000:80

echo.
echo Method 2 - Service port-forward (if service exists):
echo kubectl port-forward -n NAMESPACE_NAME svc/travel-frontend-service 3000:80

echo.
echo Method 3 - Try common service names:
echo kubectl port-forward -n NAMESPACE_NAME svc/travel-frontend 3000:80
echo kubectl port-forward -n NAMESPACE_NAME svc/frontend 3000:80

echo.
echo ⚠️ Replace NAMESPACE_NAME with the actual namespace from above.

pause