# 🌐 How to Access Your Fitness Tracker Through Kubernetes

Once your application is deployed to Kubernetes, there are several ways to access it:

## 🎯 **Method 1: Port Forwarding (Recommended for Development)**

After running `deploy-to-k8s.bat`, use these commands in separate command prompt windows:

### **Access Frontend (React App)**
```cmd
kubectl port-forward -n fitness-app svc/fitness-frontend-service 3000:80
```
**Then open:** http://localhost:3000

### **Access Backend API**
```cmd
kubectl port-forward -n fitness-app svc/fitness-backend-service 8081:8081
```
**API Base URL:** http://localhost:8081/api

### **Access MySQL Database (if needed)**
```cmd
kubectl port-forward -n fitness-app svc/fitness-mysql-service 3306:3306
```

## 🎯 **Method 2: Direct Service Access**

If you have a LoadBalancer or NodePort service:

### **Frontend Access**
```cmd
minikube service fitness-frontend-service -n fitness-app --url
```
or
```cmd
kubectl get svc fitness-frontend-service -n fitness-app
```
Look for the `EXTERNAL-IP` or `PORT(S)` column.

## 🎯 **Method 3: Ingress Access (Production)**

If you have an Ingress controller set up:

### **Frontend via Ingress**
```
http://fitness-app.local
```
*(You'd need to add `fitness-app.local` to your hosts file)*

### **Backend via Ingress**
```
http://fitness-app.local/api
```

## 🚀 **Quick Access Script**

I've created a script to make port-forwarding easier:

```cmd
access-app.bat
```

This will start port-forwarding for both frontend and backend.

## 📱 **What You'll See**

### **Frontend (http://localhost:3000)**
- Your React Fitness Tracker application
- Login/Signup pages
- Dashboard with fitness tracking features

### **Backend API (http://localhost:8081/api)**
- REST API endpoints
- Health check: http://localhost:8081/actuator/health
- User management endpoints
- Workout logging endpoints

## 🔗 **API Endpoints**

Once running, you can test these endpoints:

### **Health Check**
```
GET http://localhost:8081/actuator/health
```

### **User Operations**
```
POST http://localhost:8081/api/users/register
POST http://localhost:8081/api/users/login
GET  http://localhost:8081/api/users/profile
```

### **Workout Operations**
```
GET    http://localhost:8081/api/workout-logs
POST   http://localhost:8081/api/workout-logs
PUT    http://localhost:8081/api/workout-logs/{id}
DELETE http://localhost:8081/api/workout-logs/{id}
```

### **Goals Operations**
```
GET    http://localhost:8081/api/goals
POST   http://localhost:8081/api/goals
PUT    http://localhost:8081/api/goals/{id}
DELETE http://localhost:8081/api/goals/{id}
```

## ⚡ **Quick Start Commands**

1. **Deploy the app:**
   ```cmd
   deploy-to-k8s.bat
   ```

2. **Wait for deployment (about 2-3 minutes)**

3. **Start port forwarding:**
   ```cmd
   kubectl port-forward -n fitness-app svc/fitness-frontend-service 3000:80
   ```

4. **Open your browser:**
   ```
   http://localhost:3000
   ```

## 🛠️ **Troubleshooting Access**

### **If localhost:3000 doesn't work:**
- Check if port 3000 is already in use
- Try a different port: `kubectl port-forward -n fitness-app svc/fitness-frontend-service 8080:80`
- Then open: http://localhost:8080

### **If API calls fail:**
- Make sure backend port-forwarding is running on port 8081
- Check CORS configuration in backend

### **To check if services are running:**
```cmd
check-status.bat
```

## 🎉 **Expected Result**

After successful deployment and port-forwarding:

- **Frontend:** http://localhost:3000 → Your fitness tracker web app
- **Backend API:** http://localhost:8081/api → REST API
- **Database:** Automatically managed by Kubernetes

**That's it! Your Fitness Tracker will be fully accessible through these URLs! 🚀**