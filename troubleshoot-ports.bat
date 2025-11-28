@echo off
echo 🔧 Troubleshooting Port Forwarding Issue

echo.
echo 📋 Step 1: Check pod details
echo ============================

REM Get detailed information about the travel-frontend pod
echo Getting details for travel-frontend pod...
kubectl describe pod travel-frontend-b8b55945-7hqdg

echo.
echo 🔍 Step 2: Check pod logs
echo ========================
echo Checking if the pod is actually running and serving content...
kubectl logs travel-frontend-b8b55945-7hqdg --tail=20

echo.
echo 🚪 Step 3: Check exposed ports
echo =============================
echo Looking for exposed container ports...
kubectl get pod travel-frontend-b8b55945-7hqdg -o jsonpath='{.spec.containers[*].ports[*].containerPort}' && echo

echo.
echo 🌐 Step 4: Try different port combinations
echo ==========================================
echo Testing common port combinations...

echo.
echo Testing port 80:
kubectl port-forward travel-frontend-b8b55945-7hqdg 3000:80 &
set PID1=%ERRORLEVEL%
timeout /t 3 /nobreak >nul
taskkill /F /PID %PID1% >nul 2>&1

echo.
echo Testing port 3000:
kubectl port-forward travel-frontend-b8b55945-7hqdg 8080:3000 &
set PID2=%ERRORLEVEL%
timeout /t 3 /nobreak >nul
taskkill /F /F /PID %PID2% >nul 2>&1

echo.
echo Testing port 8080:
kubectl port-forward travel-frontend-b8b55945-7hqdg 8081:8080 &
set PID3=%ERRORLEVEL%
timeout /t 3 /nobreak >nul
taskkill /F /F /PID %PID3% >nul 2>&1

echo.
echo 🔍 Step 5: Check if it's running in a specific namespace
echo ========================================================
echo Checking all namespaces for travel-frontend...
for /f "tokens=1,2,3" %%a in ('kubectl get pods --all-namespaces ^| findstr "travel-frontend"') do (
    echo Found in namespace: %%a
    echo Try: kubectl port-forward -n %%a travel-frontend-b8b55945-7hqdg 3000:80
)

echo.
echo 🛠️ Step 6: Alternative solutions
echo ===============================
echo.
echo If port 80 doesn't work, try these:
echo.
echo Method A - Use the actual exposed port:
echo kubectl port-forward travel-frontend-b8b55945-7hqdg 3000:ACTUAL_PORT
echo.
echo Method B - Check the deployment/service:
echo kubectl get deployment -A | findstr travel
echo kubectl get service -A | findstr travel
echo.
echo Method C - Try direct clusterIP access:
echo kubectl get service travel-frontend -n NAMESPACE
echo kubectl get svc -o wide -n NAMESPACE

echo.
echo ✅ Next steps: Based on the port information above, use the correct port mapping.

pause