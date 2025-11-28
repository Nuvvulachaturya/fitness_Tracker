#!/bin/bash

# Fitness Tracker - Kubernetes Deployment Script
# This script builds Docker images and deploys to Kubernetes

set -e

# Configuration
REGISTRY="nuvvulachaturya"
BACKEND_IMAGE="fitness-backend"
FRONTEND_IMAGE="fitness-frontend"
TAG="v1"
NAMESPACE="fitness-app"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}🚀 Starting Fitness Tracker Kubernetes Deployment${NC}"

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo -e "${RED}❌ Docker is not running. Please start Docker and try again.${NC}"
    exit 1
fi

# Check if kubectl is configured
if ! kubectl cluster-info > /dev/null 2>&1; then
    echo -e "${RED}❌ kubectl is not configured or no cluster connection.${NC}"
    exit 1
fi

echo -e "${YELLOW}📦 Building Backend Docker Image...${NC}"
cd backend/fitness-tracker-backend
docker build -t ${REGISTRY}/${BACKEND_IMAGE}:${TAG} .
echo -e "${GREEN}✅ Backend image built successfully${NC}"

echo -e "${YELLOW}📦 Building Frontend Docker Image...${NC}"
cd ../../frontend/fitness-tracker-frontend
docker build -f Dockerfile.frontend -t ${REGISTRY}/${FRONTEND_IMAGE}:${TAG} .
echo -e "${GREEN}✅ Frontend image built successfully${NC}"

echo -e "${YELLOW}🏷️  Tagging images for registry...${NC}"
docker tag ${REGISTRY}/${BACKEND_IMAGE}:${TAG} ${REGISTRY}/${BACKEND_IMAGE}:latest
docker tag ${REGISTRY}/${FRONTEND_IMAGE}:${TAG} ${REGISTRY}/${FRONTEND_IMAGE}:latest

echo -e "${YELLOW}📤 Pushing images to Docker Hub...${NC}"
docker push ${REGISTRY}/${BACKEND_IMAGE}:${TAG}
docker push ${REGISTRY}/${BACKEND_IMAGE}:latest
docker push ${REGISTRY}/${FRONTEND_IMAGE}:${TAG}
docker push ${REGISTRY}/${FRONTEND_IMAGE}:latest

echo -e "${GREEN}✅ Images pushed to registry successfully${NC}"

echo -e "${YELLOW}🔧 Creating Kubernetes namespace...${NC}"
kubectl create namespace ${NAMESPACE} --dry-run=client -o yaml | kubectl apply -f -

echo -e "${YELLOW}🚀 Deploying to Kubernetes...${NC}"
kubectl apply -f fullstack-deployment.yaml -n ${NAMESPACE}

echo -e "${YELLOW}⏳ Waiting for deployments to be ready...${NC}"
kubectl wait --for=condition=available --timeout=300s deployment/fitness-backend -n ${NAMESPACE}
kubectl wait --for=condition=available --timeout=300s deployment/fitness-frontend -n ${NAMESPACE}

echo -e "${GREEN}🎉 Deployment completed successfully!${NC}"

echo -e "${YELLOW}📊 Getting deployment status...${NC}"
kubectl get pods -n ${NAMESPACE}
kubectl get services -n ${NAMESPACE}

echo -e "${GREEN}🌐 To access the application:${NC}"
echo -e "${YELLOW}Frontend: kubectl port-forward -n ${NAMESPACE} svc/fitness-frontend-service 3000:80${NC}"
echo -e "${YELLOW}Backend: kubectl port-forward -n ${NAMESPACE} svc/fitness-backend-service 8081:8081${NC}"

echo -e "${GREEN}✅ All done! Your Fitness Tracker is now running on Kubernetes!${NC}"