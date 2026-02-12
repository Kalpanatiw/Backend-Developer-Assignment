# SETUP GUIDE

## Complete Step-by-Step Setup Instructions

### Prerequisites Installation

#### 1. Install Node.js
- Download from: https://nodejs.org/ (LTS version recommended)
- Verify installation:
  ```bash
  node --version
  npm --version
  ```

#### 2. MongoDB Setup
- Create free account at: https://mongodb.com/cloud/atlas
- Create a new cluster
- Get connection string (looks like):
  ```
  mongodb+srv://username:password@cluster.mongodb.net/database_name?retryWrites=true&w=majority
  ```

---

## Backend Setup (Detailed)

### Step 1: Navigate to Backend
```bash
cd backend-developer-assignment/backend
```

### Step 2: Install Dependencies
```bash
npm install
```

This will install:
- express (web framework)
- mongoose (MongoDB ODM)
- bcryptjs (password hashing)
- jsonwebtoken (JWT auth)
- joi (validation)
- swagger-ui-express (API docs)
- cors (cross-origin support)

### Step 3: Create Environment File
```bash
# Copy template
cp .env.example .env

# Edit .env with your settings
```

### Step 4: Update .env File
Edit `.env` and replace:
```
MONGODB_URI=YOUR_MONGODB_CONNECTION_STRING
JWT_SECRET=generate_a_random_string_here
JWT_EXPIRY=7d
NODE_ENV=development
PORT=5000
CORS_ORIGIN=http://localhost:3000
```

**How to generate JWT_SECRET:**
```bash
# Option 1: Use Node
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"

# Option 2: Use OpenSSL
openssl rand -hex 32
```

### Step 5: Start Backend Server
```bash
npm start
```

Or with auto-reload:
```bash
npm run dev
```

**Expected Output:**
```
✅ Server running on port 5000
📚 API Documentation: http://localhost:5000/api-docs
🏥 Health Check: http://localhost:5000/api/v1/health
```

### Step 6: Verify Backend is Running
Open browser and visit:
- `http://localhost:5000/api/v1/health` - Should return success
- `http://localhost:5000/api-docs` - Swagger UI documentation

---

## Frontend Setup (Detailed)

### Step 1: Navigate to Frontend (New Terminal)
```bash
cd backend-developer-assignment/frontend
```

### Step 2: Install Dependencies
```bash
npm install
```

This will install:
- react (UI library)
- react-dom (React DOM rendering)
- react-router-dom (routing)
- axios (HTTP client)

### Step 3: Create Environment File (Optional)
```bash
# Create .env file in frontend directory
echo REACT_APP_API_URL=http://localhost:5000/api/v1 > .env
```

### Step 4: Start Frontend Server
```bash
npm start
```

**Expected Output:**
```
Compiled successfully!

You can now view frontend in the browser.

  Local:            http://localhost:3000
  On Your Network:  http://192.168.x.x:3000
```

### Step 5: Verify Frontend is Running
- Browser will automatically open to `http://localhost:3000`
- You should see Login/Register page

---

## Testing the Application

### Test Scenario 1: Complete User Flow

#### Register New User
1. Visit `http://localhost:3000/register`
2. Fill form:
   - Full Name: `John Doe`
   - Email: `john@example.com`
   - Password: `password123`
3. Click Register
4. Should redirect to dashboard

#### Create Tasks
1. On dashboard, click "➕ Add New Task"
2. Fill form:
   - Title: `Learn Backend Development`
   - Description: `Complete Node.js course`
   - Status: `in-progress`
   - Priority: `high`
   - Due Date: `2023-12-31`
3. Click "Create Task"
4. Task should appear in list

#### Update Task
1. Click ✏️ Edit on any task
2. Change status to `completed`
3. Click "Update Task"
4. Verify changes in list

#### Delete Task
1. Click 🗑️ Delete on any task
2. Confirm deletion
3. Task should be removed

#### Filter Tasks
1. Use dropdown filters for status and priority
2. List should update based on filters

#### Logout
1. Click "Logout" button
2. Should redirect to login page

### Test Scenario 2: API Testing with Postman

#### 1. Import Collection
- Download Postman from: https://www.postman.com/downloads/
- Import `postman_collection.json` (if provided)
- Or create requests manually

#### 2. Test Register Endpoint
```
POST http://localhost:5000/api/v1/auth/register
Content-Type: application/json

{
  "fullName": "Jane Smith",
  "email": "jane@example.com",
  "password": "password456"
}
```

**Expected Response (201):**
```json
{
  "success": true,
  "message": "User registered successfully",
  "data": {
    "user": {...},
    "token": "eyJhbGci..."
  }
}
```

#### 3. Test Login Endpoint
```
POST http://localhost:5000/api/v1/auth/login
Content-Type: application/json

{
  "email": "jane@example.com",
  "password": "password456"
}
```

**Save the token from response - you'll need it for next requests**

#### 4. Test Create Task
```
POST http://localhost:5000/api/v1/tasks
Authorization: Bearer <PASTE_TOKEN_HERE>
Content-Type: application/json

{
  "title": "Sample Task",
  "description": "Task description",
  "status": "pending",
  "priority": "high",
  "dueDate": "2023-12-31"
}
```

#### 5. Test Get All Tasks
```
GET http://localhost:5000/api/v1/tasks?status=pending
Authorization: Bearer <PASTE_TOKEN_HERE>
```

#### 6. Test Get Task by ID
```
GET http://localhost:5000/api/v1/tasks/<TASK_ID>
Authorization: Bearer <PASTE_TOKEN_HERE>
```

#### 7. Test Update Task
```
PUT http://localhost:5000/api/v1/tasks/<TASK_ID>
Authorization: Bearer <PASTE_TOKEN_HERE>
Content-Type: application/json

{
  "status": "completed",
  "priority": "medium"
}
```

#### 8. Test Delete Task
```
DELETE http://localhost:5000/api/v1/tasks/<TASK_ID>
Authorization: Bearer <PASTE_TOKEN_HERE>
```

---

## Common Issues & Solutions

### Issue: "Cannot find module 'express'"
**Solution:**
```bash
cd backend
npm install
```

### Issue: "MongoDB connection failed"
**Solution:**
1. Verify MongoDB connection string in .env
2. Check MongoDB Atlas:
   - Is cluster running?
   - Is IP whitelisted?
   - Are credentials correct?
3. Test connection:
   ```bash
   node -e "const uri='YOUR_CONNECTION_STRING'; console.log(uri)"
   ```

### Issue: "CORS error in browser"
**Solution:**
1. Check `CORS_ORIGIN` in backend .env matches frontend URL
2. Default should be `http://localhost:3000`

### Issue: "Port 5000 or 3000 already in use"
**Solution:**
- Windows:
  ```bash
  netstat -ano | findstr :5000
  taskkill /PID <PID> /F
  ```
- Mac/Linux:
  ```bash
  lsof -i :5000
  kill -9 <PID>
  ```

### Issue: "npm: command not found"
**Solution:**
- Reinstall Node.js from: https://nodejs.org/

### Issue: "Token expired or invalid"
**Solution:**
1. Logout and login again
2. Token valid for 7 days
3. Check JWT_SECRET matches in .env

---

## File Structure Quick Reference

```
backend-developer-assignment/
├── backend/
│   ├── src/
│   │   ├── index.js              ← Start here for backend
│   │   ├── controllers/          ← Business logic
│   │   ├── models/               ← Database schemas
│   │   ├── routes/               ← API endpoints
│   │   ├── middleware/           ← Auth, validation
│   │   └── config/               ← Database, Swagger
│   ├── package.json              ← Dependencies
│   ├── .env.example              ← Template
│   └── .env                       ← Your settings (not in git)
│
├── frontend/
│   ├── src/
│   │   ├── index.js              ← Entry point
│   │   ├── App.js                ← Main component
│   │   ├── pages/                ← Page components
│   │   ├── components/           ← Reusable components
│   │   ├── api/                  ← API calls
│   │   └── styles/               ← CSS files
│   ├── public/
│   │   └── index.html            ← HTML template
│   └── package.json              ← Dependencies
│
└── README.md                      ← Full documentation
```

---

## Development Tips

### 1. Debugging Backend
```javascript
// Add console logs
console.log('Debug info:', data);

// Use debugger
node --inspect src/index.js
// Then open chrome://inspect
```

### 2. Debugging Frontend
- Open browser DevTools: F12
- Check Console tab for errors
- Check Network tab for API calls

### 3. MongoDB Query Testing
```bash
# Using MongoDB Shell
mongosh "mongodb+srv://user:pass@cluster.mongodb.net/database"
db.users.find()
db.tasks.find()
```

### 4. Testing JWT Token
```bash
# Decode token at: https://jwt.io
# Paste token to see payload
```

---

## Next Steps After Setup

1. ✅ Test all API endpoints
2. ✅ Create 5-10 tasks
3. ✅ Test filtering and sorting
4. ✅ Test role-based access
5. ✅ Review code structure
6. ✅ Understand JWT flow
7. ✅ Deploy (optional)

---

## Helpful Resources

- Express.js Docs: https://expressjs.com/
- MongoDB Docs: https://docs.mongodb.com/
- React Docs: https://react.dev/
- JWT Docs: https://jwt.io/
- Swagger Docs: https://swagger.io/

---

**Need Help?**
1. Check the main README.md for detailed API docs
2. Review error messages in console
3. Check backend logs for API errors
4. Use Swagger UI at `/api-docs` for interactive testing
