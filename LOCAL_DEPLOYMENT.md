# 🚀 Local Deployment Guide

## Option 1: Using MongoDB Atlas (Cloud - Recommended) ✅

### Step 1: Create Free MongoDB Atlas Account
1. Go to https://www.mongodb.com/cloud/atlas
2. Sign up (free tier)
3. Create a new cluster (M0 - Free tier)
4. Create a database user with username/password
5. Get connection string

### Step 2: Update .env file
Edit `backend/.env`:
```
MONGODB_URI=mongodb+srv://YOUR_USERNAME:YOUR_PASSWORD@YOUR_CLUSTER.mongodb.net/backend_assignment?retryWrites=true&w=majority
JWT_SECRET=your_secret_key_here
JWT_EXPIRY=7d
NODE_ENV=development
PORT=5000
CORS_ORIGIN=http://localhost:3000
```

### Step 3: Start Backend
```bash
cd backend
npm start
```
Backend will run on: http://localhost:5000

### Step 4: Start Frontend (New Terminal)
```bash
cd frontend
npm install
npm start
```
Frontend will run on: http://localhost:3000

---

## Option 2: Using Local MongoDB

### Prerequisites
- MongoDB installed locally: https://docs.mongodb.com/manual/installation/

### Step 1: Start MongoDB Service
```bash
# Windows
net start MongoDB

# Or start mongod directly
mongod
```

### Step 2: Update .env
```
MONGODB_URI=mongodb://localhost:27017/backend_assignment
```

### Step 3: Follow backend and frontend startup above

---

## Quick Test

### Test Backend API
```bash
curl http://localhost:5000/api/v1/health
```

Should return:
```json
{
  "success": true,
  "message": "API is running",
  "timestamp": "2026-02-12T..."
}
```

### Access Frontend
Open browser: http://localhost:3000

### Access API Docs
Open browser: http://localhost:5000/api-docs

---

## Default Test Account

Once backend is running, register with:
- Email: test@example.com
- Password: password123
- Full Name: Test User

Then login and start creating tasks!
