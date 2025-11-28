import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

// Detect environment (local or production)
const isLocal = process.env.NODE_ENV !== 'production'

// Choose backend URL dynamically
const backendTarget = isLocal
  ? 'http://localhost:30084' // NodePort — local dev
  : 'http://fitness-backend:8081' // Kubernetes internal service

export default defineConfig({
  plugins: [react()],
  server: {
    port: 3000,
    proxy: {
      '/api': {
        target: backendTarget,
        changeOrigin: true,
        secure: false,
      },
    },
  },
})
