# Fitness Tracker Backend - API Endpoints

## 🎯 Backend Status: ✅ RUNNING
- **Port**: 8083
- **Base URL**: http://localhost:8083
- **Status**: Active and responding

## 📋 Available API Endpoints:

### User Management (`/api/users`)
- `POST /api/users/register` - Register new user
- `POST /api/users/login` - User login
- `GET /api/users/profile/{email}` - Get user profile
- `PUT /api/users/profile/{email}` - Update user profile

### Goals Management (`/api/goals`)
- `POST /api/goals/{email}` - Create goal for user
- `GET /api/goals/{email}` - Get user's goals
- `PUT /api/goals/{id}/achieved` - Update goal achievement
- `DELETE /api/goals/{id}` - Delete goal

### Workout Management (`/api/workouts`)
- `POST /api/workouts/{email}` - Log workout for user
- `GET /api/workouts/{email}` - Get user's workouts
- `GET /api/workouts/{email}/week` - Get weekly workouts

## 🧪 Test Commands:

```bash
# Test backend health (should return 404 for /api, but server responds)
curl http://localhost:8083/api

# Test user registration
curl -X POST http://localhost:8083/api/users/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com", 
    "password": "password123",
    "age": 30,
    "gender": "Male",
    "weight": 75,
    "height": 180
  }'

# Test user login
curl -X POST http://localhost:8083/api/users/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "password123"
  }'
```

## 🔗 Frontend Integration:
- Frontend API configured for: `http://localhost:8083/api`
- No CORS issues for frontend running on port 5174

## ⚠️ Common Issues:
- If getting 404 on `/api` - this is NORMAL (no root endpoint exists)
- Use specific endpoints like `/api/users/login` instead
- Ensure MySQL database is running for full functionality