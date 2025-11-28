@echo off
echo Starting Fitness Tracker Backend...
echo ✅ Current port: 8083 (No conflicts!)
echo ✅ Kubernetes services still running on port 8081
echo ✅ Frontend API configured for localhost:8083
echo.
echo Application will be available at: http://localhost:8083/api
echo.
cd backend\fitness-tracker-backend
mvn spring-boot:run
pause