# 🚀 LOCAL DEPLOYMENT INSTRUCTIONS

## ⏱️ Time Required: 15-20 minutes

---

## 📋 STEP-BY-STEP GUIDE

### STEP 1: Prepare MongoDB Database (5 minutes)

**Option A: MongoDB Atlas (Recommended - Cloud)**

1. Go to: https://www.mongodb.com/cloud/atlas
2. Click "Try Free"
3. Sign up with email
4. Create Organization → Create Project
5. Create a Database:
   - Click "Build a Database"
   - Select "M0 FREE" tier ✅
   - Region: Select your region (default is fine)
   - Create Database
6. Create Database User:
   - Username: `mongouser` (or your choice)
   - Password: `mongopass123` (or your choice)
   - Remember these credentials!
7. Network Access:
   - Click "Network Access"
   - Click "Add IP Address"
   - Add: `0.0.0.0/0` (Allow all)
   - Confirm
8. Get Connection String:
   - Go back to "Databases"
   - Click "CONNECT" button
   - Choose "Drivers"
   - Select "Node.js" and version "5.9 or later"
   - Copy the connection string

**Your connection string will look like:**
```
mongodb+srv://mongouser:mongopass123@cluster0.abc123.mongodb.net/backend_assignment?retryWrites=true&w=majority
```

**Option B: Local MongoDB (If installed)**

```
mongodb://localhost:27017/backend_assignment
```

---

### STEP 2: Update .env Configuration (2 minutes)

1. Navigate to: `c:\Users\kalti\Downloads\backend-developer-assignment\backend\`
2. Open file: `.env` (created during setup)
3. Replace the `MONGODB_URI` value:

**Before:**
```env
MONGODB_URI=mongodb+srv://YOUR_USERNAME:YOUR_PASSWORD@YOUR_CLUSTER.mongodb.net/backend_assignment?retryWrites=true&w=majority
```

**After (Example):**
```env
MONGODB_URI=mongodb+srv://mongouser:mongopass123@cluster0.abc123.mongodb.net/backend_assignment?retryWrites=true&w=majority
JWT_SECRET=your_super_secret_jwt_key_for_testing
JWT_EXPIRY=7d
NODE_ENV=development
PORT=5000
CORS_ORIGIN=http://localhost:3000
```

**Save the file!**

---

### STEP 3: Start Backend Server (2 minutes)

1. Open **PowerShell** or **Command Prompt**
2. Navigate to backend folder:
   ```powershell
   cd "c:\Users\kalti\Downloads\backend-developer-assignment\backend"
   ```
3. Start the server:
   ```powershell
   npm start
   ```
4. Wait for output:
   ```
   ✅ Server running on port 5000
   📚 API Documentation: http://localhost:5000/api-docs
   🏥 Health Check: http://localhost:5000/api/v1/health
   ```

**✅ Backend is running! Keep this terminal open.**

---

### STEP 4: Start Frontend Server (3 minutes)

1. Open **NEW PowerShell/Command Prompt window**
2. Navigate to frontend folder:
   ```powershell
   cd "c:\Users\kalti\Downloads\backend-developer-assignment\frontend"
   ```
3. Install dependencies (first time only):
   ```powershell
   npm install
   ```
   Wait for completion (2-3 minutes)

4. Start the app:
   ```powershell
   npm start
   ```
5. Wait for output showing webpack compiled or browser opens automatically
6. Browser will open: **http://localhost:3000** 🎉

**✅ Frontend is running!**

---

## 🎯 Test the Application

### Access Points

| Service | URL | Purpose |
|---------|-----|---------|
| Frontend Dashboard | http://localhost:3000 | Main application |
| API Docs (Swagger) | http://localhost:5000/api-docs | Interactive API testing |
| Health Check | http://localhost:5000/api/v1/health | API status |

### Test Steps

#### 1. Register New Account
- Go to http://localhost:3000
- Click "Register" button
- Fill in:
  - Full Name: `John Doe`
  - Email: `john@example.com`
  - Password: `password123`
- Click "Register"
- ✅ Should redirect to dashboard

#### 2. Create Your First Task
- Click "Create Task" button
- Fill in:
  - Title: `My First Task`
  - Description: `This is a test task`
  - Due Date: Pick any date
  - Status: `pending` (default)
  - Priority: `medium` (default)
- Click "Create Task"
- ✅ Task appears in list

#### 3. Test Task Features
- **Filter:** Click status/priority filters
- **Edit:** Click edit button, modify task, save
- **Delete:** Click delete button to remove
- **View All:** Remove filters to see all tasks

#### 4. Test API Documentation
- Go to http://localhost:5000/api-docs
- See all 8 endpoints documented
- Try endpoints in interactive UI

---

## ✅ Success Indicators

### Backend Running ✅
```
✅ Server running on port 5000
📚 API Documentation: http://localhost:5000/api-docs
🏥 Health Check: http://localhost:5000/api/v1/health
MongoDB Connected: cluster0.abc123.mongodb.net
```

### Frontend Running ✅
- Application loads at http://localhost:3000
- Can see Register/Login pages
- No errors in browser console

### Database Connected ✅
- Successfully register new account
- Tasks save in database
- Can retrieve tasks in dashboard

---

## 🛑 Troubleshooting

### Backend Won't Start

**Error: `querySrv ENOTFOUND`**
```
Error: querySrv ENOTFOUND _mongodb._tcp.cluster0.xxx.mongodb.net
```
**Solution:**
- ✅ Check `.env` MongoDB URI is correct
- ✅ Verify internet connection
- ✅ Check MongoDB Atlas IP whitelist (must include `0.0.0.0/0`)
- ✅ Verify username and password in connection string

**Error: `Cannot find module 'express'`**
```
Error: Cannot find module 'express'
```
**Solution:**
```powershell
cd backend
npm install
npm start
```

### Frontend Won't Start

**Error: `Port 3000 already in use`**
```
Error: listen EADDRINUSE: address already in use :::3000
```
**Solution:**
```powershell
# Kill process on port 3000
npx kill-port 3000
# Or start on different port
set PORT=3001
npm start
```

**Error: `Cannot connect to API`**
- Verify backend running on http://localhost:5000
- Check browser console for errors
- Verify `.env` `REACT_APP_API_URL` is correct

### Database Issues

**Error: `E11000 duplicate key error`**
- ✅ Email already exists, use different email
- ✅ Or delete database and recreate

**Error: `MongoAuthError`**
- ✅ Check username/password in `.env`
- ✅ Verify database user exists in MongoDB Atlas

---

## 📚 Project Structure

```
backend-developer-assignment/
│
├── backend/                    ← Node.js REST API
│   ├── src/
│   │   ├── controllers/       (Business logic)
│   │   │   ├── authController.js
│   │   │   └── taskController.js
│   │   ├── models/            (Database schemas)
│   │   │   ├── User.js
│   │   │   └── Task.js
│   │   ├── routes/            (API endpoints)
│   │   │   ├── authRoutes.js
│   │   │   └── taskRoutes.js
│   │   ├── middleware/        (Auth, validation)
│   │   │   ├── auth.js
│   │   │   ├── validation.js
│   │   │   └── schemas.js
│   │   ├── config/            (Database, Swagger)
│   │   │   ├── database.js
│   │   │   └── swagger.js
│   │   └── index.js           (Main server)
│   ├── .env                   (Configuration)
│   ├── .env.example           (Template)
│   ├── package.json           (Dependencies)
│   └── .gitignore
│
├── frontend/                  ← React Dashboard
│   ├── src/
│   │   ├── pages/            (Page components)
│   │   │   ├── Login.js
│   │   │   ├── Register.js
│   │   │   └── Dashboard.js
│   │   ├── components/       (Reusable components)
│   │   │   ├── TaskForm.js
│   │   │   ├── TaskList.js
│   │   │   └── PrivateRoute.js
│   │   ├── api/              (API integration)
│   │   │   ├── client.js     (Axios config)
│   │   │   └── index.js      (API functions)
│   │   ├── styles/           (CSS files)
│   │   │   ├── Auth.css
│   │   │   ├── Dashboard.css
│   │   │   ├── TaskForm.css
│   │   │   └── TaskList.css
│   │   ├── App.js            (Main app component)
│   │   ├── index.js          (Entry point)
│   │   └── index.css         (Global styles)
│   ├── public/
│   │   └── index.html        (HTML template)
│   ├── package.json          (Dependencies)
│   └── .gitignore
│
├── Documentation/
│   ├── README.md             (Complete docs)
│   ├── QUICKSTART.md         (5-minute setup)
│   ├── LOCALHOST_SETUP.md    (This file)
│   ├── SETUP_GUIDE.md        (Detailed guide)
│   ├── API_EXAMPLES.md       (Code examples)
│   ├── DEPLOYMENT_GUIDE.md   (Production)
│   └── PROJECT_SUMMARY.md    (Overview)
│
├── Configuration/
│   ├── Postman_Collection.json
│   ├── package.json          (Root config)
│   ├── .gitignore
│   └── setup.bat             (Auto setup)
│
└── [This file]
```

---

## 🔑 Key Endpoints

### Authentication
```
POST   /api/v1/auth/register  - Create account
POST   /api/v1/auth/login     - Login
GET    /api/v1/auth/me        - Get current user
```

### Tasks
```
GET    /api/v1/tasks          - Get all tasks
POST   /api/v1/tasks          - Create task
GET    /api/v1/tasks/:id      - Get single task
PUT    /api/v1/tasks/:id      - Update task
DELETE /api/v1/tasks/:id      - Delete task
```

### Health Check
```
GET    /api/v1/health         - Check API status
```

---

## 🔐 Default Test Credentials

After registration, use:
```
Email: test@example.com
Password: password123
```

Or create your own during registration!

---

## 📺 Expected Output

### Backend Terminal
```
PS C:\backend-developer-assignment\backend> npm start

> backend-developer-assignment@1.0.0 start
> node src/index.js

MongoDB Connected: cluster0.abc123.mongodb.net

✅ Server running on port 5000
📚 API Documentation: http://localhost:5000/api-docs
🏥 Health Check: http://localhost:5000/api/v1/health
```

### Frontend Terminal
```
PS C:\backend-developer-assignment\frontend> npm start

  You can now view app in the browser.

  Local:            http://localhost:3000
  On Your Network:  http://192.168.x.x:3000

  Note that the development build is not optimized.
```

### Browser
- Dashboard appears at http://localhost:3000
- Can register, login, create tasks
- Can see all 8 API endpoints at http://localhost:5000/api-docs

---

## ✨ What You Can Do

### Frontend Features
✅ Register new account  
✅ Login with email/password  
✅ Create tasks with title, description, date, status, priority  
✅ View all your tasks  
✅ Filter tasks by status or priority  
✅ Edit existing tasks  
✅ Delete tasks  
✅ Logout  
✅ Protected dashboard (requires login)  

### Backend Features
✅ User registration with validation  
✅ Secure login with JWT tokens  
✅ Password hashing with bcryptjs  
✅ Role-based access control  
✅ Create, read, update, delete tasks  
✅ Filter tasks by status/priority  
✅ Comprehensive error handling  
✅ API documentation with Swagger  

---

## 🎓 Learning from This Project

You'll learn:
- ✅ RESTful API design
- ✅ JWT authentication
- ✅ Password security (bcryptjs)
- ✅ MongoDB and Mongoose
- ✅ React fundamentals
- ✅ API integration in React
- ✅ Protected routes
- ✅ Form handling and validation
- ✅ State management
- ✅ Error handling
- ✅ Full-stack development

---

## 🚀 Next Steps After Testing

1. ✅ Review code in `backend/src/`
2. ✅ Review code in `frontend/src/`
3. ✅ Test all API endpoints at http://localhost:5000/api-docs
4. ✅ Read documentation files:
   - `README.md` - Full API documentation
   - `API_EXAMPLES.md` - Code examples
   - `DEPLOYMENT_GUIDE.md` - Deploy to production
5. ✅ Make improvements/customizations
6. ✅ Deploy to production (Heroku, Vercel, AWS, etc.)

---

## 📞 Quick Checklist

- [ ] Node.js installed
- [ ] MongoDB Atlas account created (or local MongoDB running)
- [ ] Connection string copied to `backend/.env`
- [ ] Backend installed: `cd backend && npm install`
- [ ] Frontend installed: `cd frontend && npm install`
- [ ] Backend running: `npm start` (Terminal 1)
- [ ] Frontend running: `npm start` (Terminal 2)
- [ ] Can access http://localhost:3000
- [ ] Can register new account
- [ ] Can login and create tasks
- [ ] Can view API docs at http://localhost:5000/api-docs

---

## ✅ You're Ready!

**Everything is set up and ready to run. Follow the steps above and you'll have a working full-stack application in minutes!**

Questions? Check:
- 📖 `README.md` - Complete documentation
- 🚀 `QUICKSTART.md` - Quick reference
- 📝 `API_EXAMPLES.md` - Code examples
- 🛠️ `SETUP_GUIDE.md` - Detailed troubleshooting

**Happy coding!** 🎉
