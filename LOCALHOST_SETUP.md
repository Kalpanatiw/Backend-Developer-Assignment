# ✅ COMPLETE LOCAL DEPLOYMENT SETUP

## 🎯 Quick Start (3 Steps)

### Step 1: Set Up MongoDB Atlas (Free Cloud Database)

1. Go to: https://www.mongodb.com/cloud/atlas
2. Click "Try Free"
3. Create Account (email, password, company: "Personal")
4. Create Organization → Create Project
5. Build a Database → Select "M0 FREE" tier
6. Choose region (AWS, US-EAST)
7. Create Database User:
   - Username: `mongouser`
   - Password: `mongopass123` (or choose your own)
8. Add IP Address: `0.0.0.0/0` (Allow all)
9. Click "Finish and Close"
10. Go to "Database" → Click "Connect" button
11. Choose "Drivers" → Select "Node.js" → Copy connection string

**Connection string will look like:**
```
mongodb+srv://mongouser:mongopass123@cluster0.xxxxx.mongodb.net/backend_assignment?retryWrites=true&w=majority
```

### Step 2: Update Backend .env File

Edit: `backend/.env`

```env
MONGODB_URI=mongodb+srv://mongouser:mongopass123@cluster0.xxxxx.mongodb.net/backend_assignment?retryWrites=true&w=majority
JWT_SECRET=your_super_secret_jwt_key_for_testing
JWT_EXPIRY=7d
NODE_ENV=development
PORT=5000
CORS_ORIGIN=http://localhost:3000
```

**Replace:**
- `mongouser` with your username
- `mongopass123` with your password
- `cluster0.xxxxx` with your actual cluster name

### Step 3: Start the Servers

#### Terminal 1 - Backend (Port 5000)
```bash
cd backend
npm start
```

Wait for: ✅ Server running on port 5000

#### Terminal 2 - Frontend (Port 3000)
```bash
cd frontend
npm install
npm start
```

Wait for: "webpack compiled with warnings"

---

## 📱 Access the Application

### Frontend Dashboard
**URL:** http://localhost:3000
- Register new account
- Login
- Create, read, update, delete tasks

### API Documentation
**URL:** http://localhost:5000/api-docs
- Interactive Swagger UI
- Test all API endpoints
- See request/response examples

### Health Check
**URL:** http://localhost:5000/api/v1/health
```json
{
  "success": true,
  "message": "API is running",
  "timestamp": "2026-02-12T..."
}
```

---

## 🧪 Test the Application

### 1. Register User
Go to http://localhost:3000
- Click "Register"
- Fill in: Full Name, Email, Password
- Click "Register"

### 2. Login
- Click "Login"
- Enter email and password
- Click "Login"

### 3. Create Task
- Click "Create Task" button
- Fill in: Title, Description, Due Date, Status, Priority
- Click "Create"

### 4. Manage Tasks
- View all tasks
- Filter by Status or Priority
- Click Edit to modify
- Click Delete to remove

---

## 🔧 Troubleshooting

### Backend won't start
**Error:** `querySrv ENOTFOUND _mongodb._tcp.xxx`
- ✅ Check MongoDB Atlas connection string in `.env`
- ✅ Make sure IP whitelist includes `0.0.0.0/0`
- ✅ Check internet connection

**Error:** `Cannot find module 'express'`
- Run: `cd backend && npm install`

### Frontend won't start
**Error:** Port 3000 already in use
- Kill process: `npx kill-port 3000`
- Or change port in frontend/.env: `PORT=3001`

**Error:** Cannot connect to API
- Check backend is running on http://localhost:5000
- Check `.env` has correct `REACT_APP_API_URL`

### Database connection issues
- Verify MongoDB Atlas cluster is created
- Check username/password in connection string
- Verify IP whitelist (add `0.0.0.0/0`)
- Test connection: `mongo "your_connection_string"`

---

## 📊 Project Structure

```
backend-developer-assignment/
├── backend/                 (Node.js REST API)
│   ├── src/
│   │   ├── controllers/    (Business logic)
│   │   ├── models/         (MongoDB schemas)
│   │   ├── routes/         (API endpoints)
│   │   ├── middleware/     (Auth, validation)
│   │   └── index.js        (Main server)
│   ├── .env               (Configuration)
│   └── package.json       (Dependencies)
│
├── frontend/              (React Dashboard)
│   ├── src/
│   │   ├── pages/        (Login, Register, Dashboard)
│   │   ├── components/   (Forms, Lists)
│   │   ├── api/          (API calls)
│   │   └── styles/       (CSS files)
│   ├── public/
│   └── package.json
│
└── Documentation/
    ├── README.md           (Full documentation)
    ├── QUICKSTART.md       (Quick setup)
    ├── SETUP_GUIDE.md      (Detailed guide)
    ├── API_EXAMPLES.md     (Code examples)
    └── DEPLOYMENT_GUIDE.md (Production setup)
```

---

## ✨ Features Available

### Backend API (8 Endpoints)
- ✅ POST /auth/register - Create account
- ✅ POST /auth/login - Login user
- ✅ GET /auth/me - Get current user
- ✅ GET /tasks - Get all tasks (filterable)
- ✅ POST /tasks - Create task
- ✅ GET /tasks/:id - Get single task
- ✅ PUT /tasks/:id - Update task
- ✅ DELETE /tasks/:id - Delete task

### Frontend Features
- ✅ User Registration & Login
- ✅ JWT Token Authentication
- ✅ Protected Dashboard
- ✅ Create Tasks
- ✅ List & Filter Tasks
- ✅ Edit & Delete Tasks
- ✅ Logout Functionality
- ✅ Error Handling
- ✅ Responsive Design

---

## 🎓 Learning Resources

### API Testing Tools
- **Postman:** Import `Postman_Collection.json`
- **cURL:** Use examples from `API_EXAMPLES.md`
- **Browser:** Visit http://localhost:5000/api-docs

### Documentation Files
- `README.md` - Complete API documentation
- `API_EXAMPLES.md` - cURL & JavaScript examples
- `SETUP_GUIDE.md` - Detailed walkthrough with troubleshooting

---

## 🚀 You're All Set!

**Time to Start:** ~10 minutes (mostly MongoDB Atlas signup)

1. ✅ Create MongoDB Atlas account
2. ✅ Copy connection string to `.env`
3. ✅ Start backend: `npm start`
4. ✅ Start frontend: `npm install && npm start`
5. ✅ Open http://localhost:3000
6. ✅ Register, login, create tasks!

**Questions?** See SETUP_GUIDE.md or API_EXAMPLES.md

Happy coding! 🎉
