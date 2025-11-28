# Fitness Tracker - Kubernetes Deployment Guide

This guide provides instructions for deploying the Fitness Tracker application (both frontend and backend) to Kubernetes.

## 📋 Prerequisites

Before deploying to Kubernetes, ensure you have the following installed:

- **Docker**: For building container images
- **kubectl**: Kubernetes command-line tool
- **Access to a Kubernetes cluster** (local like Minikube or cloud provider)
- **Docker Hub account** (or modify scripts for your preferred registry)

## 🏗️ Architecture

The Kubernetes deployment includes:

1. **MySQL Database** - Persistent storage for application data
2. **Backend Service** - Spring Boot REST API
3. **Frontend Service** - React.js web application
4. **Kubernetes Services** - Internal networking
5. **Ingress** - External access configuration

## 🚀 Quick Start

### 1. Deploy to Kubernetes

Run the deployment script:

**Windows:**
```cmd
deploy-to-k8s.bat
```

**Linux/Mac:**
```bash
./deploy-to-k8s.sh
```

The script will:
- Build Docker images for both frontend and backend
- Push images to Docker Hub
- Create the `fitness-app` namespace
- Deploy all Kubernetes resources
- Wait for services to be ready

### 2. Check Deployment Status

```cmd
check-status.bat
```

### 3. Access the Application

**Frontend (local access):**
```cmd
kubectl port-forward -n fitness-app svc/fitness-frontend-service 3000:80
```
Then open: http://localhost:3000

**Backend API (local access):**
```cmd
kubectl port-forward -n fitness-app svc/fitness-backend-service 8081:8081
```

## 📁 Files Overview

### Kubernetes Manifests
- `frontend/fitness-tracker-frontend/fullstack-deployment.yaml` - Complete deployment configuration

### Scripts
- `deploy-to-k8s.bat` / `deploy-to-k8s.sh` - Main deployment script
- `check-status.bat` - Check deployment status
- `cleanup-k8s.bat` - Clean up all resources

### Docker Configuration
- `backend/fitness-tracker-backend/Dockerfile` - Backend container
- `frontend/fitness-tracker-frontend/Dockerfile.frontend` - Frontend container

## 🔧 Configuration

### Environment Variables

The deployment uses these environment variables:

**Backend:**
- `SPRING_DATASOURCE_URL`: Database connection URL
- `SPRING_DATASOURCE_USERNAME`: Database username
- `SPRING_DATASOURCE_PASSWORD`: Database password
- `SPRING_PROFILES_ACTIVE`: Spring profile (set to `kubernetes`)

**Frontend:**
- `REACT_APP_API_URL`: Backend API URL (default: `http://fitness-backend-service:8081/api`)

### Ports

- **Frontend**: 80 (mapped to LoadBalancer service)
- **Backend**: 8081
- **MySQL**: 3306

## 📊 Monitoring

### Check Pod Status
```cmd
kubectl get pods -n fitness-app
```

### View Logs
```cmd
# Backend logs
kubectl logs -f deployment/fitness-backend -n fitness-app

# Frontend logs
kubectl logs -f deployment/fitness-frontend -n fitness-app

# MySQL logs
kubectl logs -f deployment/fitness-mysql -n fitness-app
```

### Service Status
```cmd
kubectl get services -n fitness-app
kubectl get deployments -n fitness-app
```

## 🧹 Cleanup

To remove all resources:

```cmd
cleanup-k8s.bat
```

This will delete:
- All deployments and services
- Persistent volume claims
- The `fitness-app` namespace

## 🔍 Troubleshooting

### Pods Not Starting

1. Check pod status:
   ```cmd
   kubectl get pods -n fitness-app -o wide
   ```

2. Describe pod for events:
   ```cmd
   kubectl describe pod <pod-name> -n fitness-app
   ```

3. Check logs:
   ```cmd
   kubectl logs <pod-name> -n fitness-app
   ```

### Database Connection Issues

1. Ensure MySQL pod is running:
   ```cmd
   kubectl get pods -n fitness-app | grep mysql
   ```

2. Check MySQL logs:
   ```cmd
   kubectl logs -f deployment/fitness-mysql -n fitness-app
   ```

3. Verify database credentials in deployment

### Frontend Can't Connect to Backend

1. Check if backend service is running:
   ```cmd
   kubectl get svc fitness-backend-service -n fitness-app
   ```

2. Verify API URL in frontend environment variables

## 🚀 Production Considerations

For production deployments, consider:

1. **Secrets Management**: Use Kubernetes Secrets for database passwords
2. **Ingress Controller**: Configure proper ingress with SSL/TLS
3. **Resource Limits**: Set CPU and memory limits for containers
4. **Monitoring**: Add Prometheus and Grafana for monitoring
5. **Backup**: Implement database backup strategy
6. **Scaling**: Configure horizontal pod autoscaling

## 📝 Customization

### Modify Database Password

Update the password in:
1. `fullstack-deployment.yaml` (MySQL environment variables)
2. `fullstack-deployment.yaml` (Backend environment variables)

### Change Image Registry

Modify the image names in `deploy-to-k8s.bat`:
```dockerfile
docker build -t YOUR_REGISTRY/fitness-backend:v1 .
docker build -f Dockerfile.frontend -t YOUR_REGISTRY/fitness-frontend:v1 .
```

### Add Health Checks

The deployment includes readiness and liveness probes. Modify them in `fullstack-deployment.yaml` as needed.

## 🤝 Contributing

To modify the deployment:

1. Edit `fullstack-deployment.yaml`
2. Test changes with: `kubectl apply -f fullstack-deployment.yaml -n fitness-app`
3. Verify deployment: `check-status.bat`

## 📞 Support

If you encounter issues:

1. Check the troubleshooting section above
2. Verify all prerequisites are installed
3. Ensure your Kubernetes cluster is accessible
4. Check Docker Hub image availability

---

**Happy deploying! 🎉**