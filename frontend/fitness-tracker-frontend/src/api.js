// src/api.js
import axios from "axios";

const getApiBaseUrl = () => {
  // In Kubernetes, use the service name, fallback to localhost for development
  if (process.env.NODE_ENV === 'production') {
    return process.env.REACT_APP_API_URL || 'http://fitness-backend-service:8081/api';
  }
  return 'http://localhost:8083/api';
};

const api = axios.create({
  baseURL: getApiBaseUrl(),
  withCredentials: true
});

export default api;
