# 🚨 Connection Refused Fix - Step by Step

Your `ERR_CONNECTION_REFUSED` error means the port forwarding isn't working. Here's how to fix it:

## 🔍 **Step 1: Run Diagnostic**

```cmd
troubleshoot-ports.bat
```

This will show you:
- The actual ports exposed by your pod
- The correct namespace
- What's running inside the pod

## 🎯 **Immediate Fixes to Try:**

### **Fix 1: Different Port Combinations**

Try these commands one by one:

```cmd
kubectl port-forward travel-frontend-b8b55945-7hqdg 3000:3000
kubectl port-forward travel-frontend-b8b55945-7hqdg 8080:8080  
kubectl port-forward travel-frontend-b8b55945-7hqdg 3001:3001
```

### **Fix 2: Check Namespace**

Your pod might be in a different namespace. Try:

```cmd
kubectl get pods --all-namespaces | findstr travel-frontend
```

If it's in `namespace-name`, use:
```cmd
kubectl port-forward -n namespace-name travel-frontend-b8b55945-7hqdg 3000:80
```

### **Fix 3: Find the Right Port**

Your container might not be exposing port 80. Try:

```cmd
kubectl describe pod travel-frontend-b8b55945-7hqdg | findstr "Port"
```

This will show you the actual port. Then use:
```cmd
kubectl port-forward travel-frontend-b8b55945-7hqdg 3000:ACTUAL_PORT
```

## 🔧 **Common Solutions:**

### **If your container exposes port 3000:**
```cmd
kubectl port-forward travel-frontend-b8b55945-7hqdg 3000:3000
```
**URL:** http://localhost:3000

### **If your container exposes port 8080:**
```cmd
kubectl port-forward travel-frontend-b8b55945-7hqdg 8080:8080
```
**URL:** http://localhost:8080

### **If it's a React/Vite app (usually 3000 or 5173):**
```cmd
kubectl port-forward travel-frontend-b8b55945-7hqdg 3000:5173
```
**URL:** http://localhost:3000

## 🆘 **Quick Test Commands:**

Run these to see what happens:

```cmd
# Test 1: Basic port-forward
kubectl port-forward travel-frontend-b8b55945-7hqdg 3000:80

# Test 2: If Test 1 fails, try this
kubectl port-forward travel-frontend-b8b55945-7hqdg 3000:3000

# Test 3: Check pod status
kubectl get pod travel-frontend-b8b55945-7hqdg

# Test 4: Check pod logs
kubectl logs travel-frontend-b8b55945-7hqdg
```

## 🎯 **Most Likely Solutions:**

1. **Port is 3000, not 80:**
   ```cmd
   kubectl port-forward travel-frontend-b8b55945-7hqdg 3000:3000
   ```

2. **Port is 5173 (Vite default):**
   ```cmd
   kubectl port-forward travel-frontend-b8b55945-7hqdg 3000:5173
   ```

3. **Different namespace:**
   ```cmd
   kubectl get pods --all-namespaces | findstr travel-frontend
   kubectl port-forward -n NAMESPACE_NAME travel-frontend-b8b55945-7hqdg 3000:80
   ```

## ✅ **Success Indicator:**

You'll know it's working when you see:
```
Forwarding from 127.0.0.1:3000 -> 80
Forwarding from [::1]:3000 -> 80
```

Then http://localhost:3000 will load your app!