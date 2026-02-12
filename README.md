# Backend Developer Assignment - Complete Solution

## 📋 Project Overview

A complete full-stack REST API with Authentication & Role-Based Access Control, featuring a scalable backend and interactive frontend UI. Built with Node.js/Express and React.

### ✨ Features Implemented

#### Backend Features
- ✅ User registration & login with JWT authentication
- ✅ Password hashing with bcryptjs
- ✅ Role-based access control (User, Admin)
- ✅ CRUD operations for Tasks entity
- ✅ Input validation and error handling
- ✅ API versioning (v1)
- ✅ Swagger/OpenAPI documentation
- ✅ MongoDB integration
- ✅ CORS enabled
- ✅ Scalable project structure

#### Frontend Features
- ✅ User authentication (Register & Login)
- ✅ Protected dashboard with JWT
- ✅ Task management (Create, Read, Update, Delete)
- ✅ Task filtering (by status and priority)
- ✅ Responsive design
- ✅ Error handling and user feedback
- ✅ Token management

---

## 🚀 Quick Start

### Prerequisites
- Node.js (v14 or higher)
- npm or yarn
- MongoDB account (MongoDB Atlas or local MongoDB)

### Backend Setup

1. **Navigate to backend directory**
   ```bash
   cd backend
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Create .env file** (copy from .env.example)
   ```bash
   cp .env.example .env
   ```

4. **Update .env with your MongoDB connection string**
   ```
   MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/backend_assignment?retryWrites=true&w=majority
   JWT_SECRET=your_super_secret_jwt_key_change_this_in_production
   JWT_EXPIRY=7d
   NODE_ENV=development
   PORT=5000
   CORS_ORIGIN=http://localhost:3000
   ```

5. **Start the backend server**
   ```bash
   npm start
   ```

   Or for development with auto-reload:
   ```bash
   npm run dev
   ```

   The backend will run on `http://localhost:5000`

### Frontend Setup

1. **Open new terminal and navigate to frontend directory**
   ```bash
   cd frontend
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Create .env file** (optional)
   ```
   REACT_APP_API_URL=http://localhost:5000/api/v1
   ```

4. **Start the React development server**
   ```bash
   npm start
   ```

   The frontend will run on `http://localhost:3000`

---

## 📚 API Documentation

### Base URL
```
http://localhost:5000/api/v1
```

### Interactive API Docs
Access Swagger UI at: `http://localhost:5000/api-docs`

### Authentication Endpoints

#### Register User
```http
POST /auth/register
Content-Type: application/json

{
  "fullName": "John Doe",
  "email": "john@example.com",
  "password": "password123"
}
```

**Response (201):**
```json
{
  "success": true,
  "message": "User registered successfully",
  "data": {
    "user": {
      "id": "65a1234567890abcdef12345",
      "fullName": "John Doe",
      "email": "john@example.com",
      "role": "user"
    },
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
  }
}
```

#### Login User
```http
POST /auth/login
Content-Type: application/json

{
  "email": "john@example.com",
  "password": "password123"
}
```

**Response (200):**
```json
{
  "success": true,
  "message": "Login successful",
  "data": {
    "user": {
      "id": "65a1234567890abcdef12345",
      "fullName": "John Doe",
      "email": "john@example.com",
      "role": "user"
    },
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
  }
}
```

#### Get Current User
```http
GET /auth/me
Authorization: Bearer <token>
```

**Response (200):**
```json
{
  "success": true,
  "data": {
    "_id": "65a1234567890abcdef12345",
    "fullName": "John Doe",
    "email": "john@example.com",
    "role": "user",
    "createdAt": "2023-10-15T10:30:00Z"
  }
}
```

### Task Endpoints

#### Get All Tasks
```http
GET /tasks?status=pending&priority=high
Authorization: Bearer <token>
```

**Query Parameters:**
- `status`: pending | in-progress | completed
- `priority`: low | medium | high
- `sortBy`: -createdAt (default)

**Response (200):**
```json
{
  "success": true,
  "count": 2,
  "data": [
    {
      "_id": "65a1234567890abcdef12346",
      "title": "Complete project",
      "description": "Finish the assignment",
      "status": "in-progress",
      "priority": "high",
      "userId": "65a1234567890abcdef12345",
      "dueDate": "2023-10-20T00:00:00Z",
      "createdAt": "2023-10-15T10:30:00Z",
      "updatedAt": "2023-10-16T14:20:00Z"
    }
  ]
}
```

#### Create Task
```http
POST /tasks
Authorization: Bearer <token>
Content-Type: application/json

{
  "title": "Complete project",
  "description": "Finish the assignment",
  "status": "pending",
  "priority": "high",
  "dueDate": "2023-10-20"
}
```

**Response (201):**
```json
{
  "success": true,
  "message": "Task created successfully",
  "data": {
    "_id": "65a1234567890abcdef12346",
    "title": "Complete project",
    "description": "Finish the assignment",
    "status": "pending",
    "priority": "high",
    "userId": "65a1234567890abcdef12345",
    "dueDate": "2023-10-20T00:00:00Z",
    "createdAt": "2023-10-15T10:30:00Z",
    "updatedAt": "2023-10-15T10:30:00Z"
  }
}
```

#### Get Task by ID
```http
GET /tasks/:id
Authorization: Bearer <token>
```

**Response (200):**
```json
{
  "success": true,
  "data": {
    "_id": "65a1234567890abcdef12346",
    "title": "Complete project",
    "description": "Finish the assignment",
    "status": "in-progress",
    "priority": "high",
    "userId": "65a1234567890abcdef12345",
    "dueDate": "2023-10-20T00:00:00Z",
    "createdAt": "2023-10-15T10:30:00Z",
    "updatedAt": "2023-10-16T14:20:00Z"
  }
}
```

#### Update Task
```http
PUT /tasks/:id
Authorization: Bearer <token>
Content-Type: application/json

{
  "status": "completed",
  "priority": "medium"
}
```

**Response (200):**
```json
{
  "success": true,
  "message": "Task updated successfully",
  "data": {
    "_id": "65a1234567890abcdef12346",
    "title": "Complete project",
    "description": "Finish the assignment",
    "status": "completed",
    "priority": "medium",
    "userId": "65a1234567890abcdef12345",
    "dueDate": "2023-10-20T00:00:00Z",
    "createdAt": "2023-10-15T10:30:00Z",
    "updatedAt": "2023-10-16T15:45:00Z"
  }
}
```

#### Delete Task
```http
DELETE /tasks/:id
Authorization: Bearer <token>
```

**Response (200):**
```json
{
  "success": true,
  "message": "Task deleted successfully"
}
```

---

## 🔐 Security Features

1. **JWT Authentication**
   - Secure token generation and validation
   - Token expiration (7 days)
   - Bearer token authorization

2. **Password Security**
   - bcryptjs hashing with salt rounds
   - Minimum 6 characters
   - Never stored in plain text

3. **Input Validation**
   - Joi schema validation
   - Email format validation
   - Required field validation
   - String length constraints

4. **Authorization**
   - Role-based access control
   - User can only access their own tasks
   - Admin access for all resources

5. **API Security**
   - CORS enabled
   - Rate limiting ready
   - Input sanitization

---

## 📁 Project Structure

```
backend-developer-assignment/
├── backend/
│   ├── src/
│   │   ├── config/
│   │   │   ├── database.js       # MongoDB connection
│   │   │   └── swagger.js        # Swagger configuration
│   │   ├── controllers/
│   │   │   ├── authController.js # Auth logic
│   │   │   └── taskController.js # Task logic
│   │   ├── middleware/
│   │   │   ├── auth.js           # JWT verification
│   │   │   ├── validation.js     # Request validation
│   │   │   └── schemas.js        # Joi schemas
│   │   ├── models/
│   │   │   ├── User.js           # User schema
│   │   │   └── Task.js           # Task schema
│   │   ├── routes/
│   │   │   ├── authRoutes.js     # Auth endpoints
│   │   │   └── taskRoutes.js     # Task endpoints
│   │   └── index.js              # Main server file
│   ├── .env.example              # Environment variables template
│   └── package.json              # Dependencies
│
├── frontend/
│   ├── src/
│   │   ├── api/
│   │   │   ├── client.js         # Axios configuration
│   │   │   └── index.js          # API calls
│   │   ├── components/
│   │   │   ├── TaskForm.js       # Task form component
│   │   │   ├── TaskList.js       # Tasks display
│   │   │   └── PrivateRoute.js   # Protected routes
│   │   ├── pages/
│   │   │   ├── Login.js          # Login page
│   │   │   ├── Register.js       # Register page
│   │   │   └── Dashboard.js      # Main dashboard
│   │   ├── styles/
│   │   │   ├── Auth.css          # Auth pages styling
│   │   │   ├── Dashboard.css     # Dashboard styling
│   │   │   ├── TaskForm.css      # Form styling
│   │   │   └── TaskList.css      # Task list styling
│   │   ├── App.js                # Main app component
│   │   └── index.js              # Entry point
│   ├── public/
│   │   └── index.html            # HTML template
│   └── package.json              # Dependencies
│
└── README.md                      # This file
```

---

## 🎯 Testing the Application

### 1. Test User Registration
- Go to `http://localhost:3000/register`
- Fill in the form with new user details
- Click Register

### 2. Test User Login
- Go to `http://localhost:3000/login`
- Use registered credentials
- Click Login

### 3. Test Task Management
- Create a new task with title, description, status, priority
- View all tasks (filtered by status/priority)
- Update task details
- Delete tasks

### 4. Test API Directly
Use Postman or curl to test API:

```bash
# Register
curl -X POST http://localhost:5000/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{"fullName":"John Doe","email":"john@test.com","password":"123456"}'

# Login
curl -X POST http://localhost:5000/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"john@test.com","password":"123456"}'

# Get Tasks (replace TOKEN)
curl http://localhost:5000/api/v1/tasks \
  -H "Authorization: Bearer TOKEN"
```

---

## 🚀 Deployment & Scalability

### Scalability Features Implemented

1. **Modular Architecture**
   - Separate controllers, models, routes
   - Easy to add new features
   - Clean separation of concerns

2. **Database Indexing**
   - User email unique index
   - Task userId index for fast queries

3. **API Versioning**
   - Routes prefixed with `/api/v1`
   - Easy to maintain backward compatibility

4. **Error Handling**
   - Centralized error responses
   - Detailed error messages
   - Proper HTTP status codes

5. **Environment Configuration**
   - Environment variables for settings
   - Different configs for dev/prod

### Future Enhancements for Scalability

1. **Caching**
   ```bash
   npm install redis
   ```
   - Cache task lists
   - Cache user data

2. **Logging**
   ```bash
   npm install winston
   ```
   - Structured logging
   - Error tracking

3. **Docker Deployment**
   ```dockerfile
   FROM node:18-alpine
   WORKDIR /app
   COPY . .
   RUN npm install
   EXPOSE 5000
   CMD ["npm", "start"]
   ```

4. **Load Balancing**
   - Use Nginx as reverse proxy
   - Multiple backend instances

5. **Microservices**
   - Separate auth service
   - Separate task service
   - Message queue for async operations

6. **Database Optimization**
   - Connection pooling
   - Query optimization
   - Database replication

---

## 🛠️ Troubleshooting

### MongoDB Connection Error
- Check MongoDB URI in .env
- Ensure MongoDB Atlas cluster is running
- Verify IP whitelist in MongoDB Atlas

### CORS Error
- Ensure CORS_ORIGIN in .env matches frontend URL
- Check browser console for specific errors

### Token Expired
- Logout and login again
- Token expires every 7 days by default

### Port Already in Use
```bash
# Backend (5000)
# Find process: netstat -ano | findstr :5000
# Kill process: taskkill /PID <PID> /F

# Frontend (3000)
# Create .env and set PORT=3001
```

---

## 📞 Support

For issues or questions:
1. Check the API documentation at `/api-docs`
2. Review the error messages in console
3. Check MongoDB connection
4. Verify environment variables

---

## 📝 Assignment Completion Checklist

✅ User registration & login APIs with JWT  
✅ Password hashing with bcryptjs  
✅ Role-based access control  
✅ CRUD APIs for tasks  
✅ API versioning  
✅ Input validation & error handling  
✅ API documentation (Swagger)  
✅ Database schema (MongoDB)  
✅ Basic React frontend  
✅ Protected dashboard  
✅ Task management UI  
✅ Error/success messages  
✅ Scalable project structure  
✅ GitHub ready with README  

---

**Created on:** February 12, 2026  
**Assignment Duration:** Completed in ~3 hours  
**Tech Stack:** Node.js, Express, MongoDB, React, JWT
