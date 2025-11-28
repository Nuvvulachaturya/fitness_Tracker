#!/bin/bash

# Quick Test - Deploy just a simple nginx to verify Kubernetes is working
# This is a minimal test to see if pods appear in Docker Desktop

echo "🧪 Quick Kubernetes Test"
echo "This will create a simple nginx pod to verify everything works..."

# Check if namespace exists, if not create it
kubectl get namespace fitness-app > /dev/null 2>&1
if [ $? -ne 0 ]; then
    echo "Creating fitness-app namespace..."
    kubectl create namespace fitness-app
fi

# Deploy a simple nginx pod
echo "Creating test nginx pod..."
kubectl create deployment test-nginx --image=nginx:latest --namespace=fitness-app

echo "Waiting 10 seconds for pod to start..."
sleep 10

echo "Current pods in fitness-app namespace:"
kubectl get pods -n fitness-app

echo ""
echo "🌐 To see this in Docker Desktop:"
echo "1. Open Docker Desktop"
echo "2. Click 'Kubernetes' in the left sidebar"
echo "3. Look for pods in the 'fitness-app' namespace"
echo ""
echo "You should see: test-nginx-xxxxxxxxxx"

echo ""
echo "🧹 To clean up this test:"
echo "kubectl delete deployment test-nginx -n fitness-app"

echo ""
echo "✅ If you see the pod, your Kubernetes setup is working!"
echo "   Now run deploy-to-k8s.bat to deploy the full Fitness Tracker app."