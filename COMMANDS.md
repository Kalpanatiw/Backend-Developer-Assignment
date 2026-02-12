# 🎬 COPY & PASTE COMMANDS

## EXACT COMMANDS TO RUN YOUR APPLICATION

---

## STEP 1: GET MONGODB CONNECTION STRING

Visit: https://www.mongodb.com/cloud/atlas

**Steps:**
1. Click "Try Free" → Sign up
2. Create Organization → Create Project → Build Database
3. Select "M0 FREE" tier
4. Create Database User:
   - Username: `mongouser`
   - Password: `mongopass123`
5. Network Access → Add IP `0.0.0.0/0`
6. Click "Databases" → "Connect" → "Drivers" → "Node.js"
7. Copy the connection string (looks like below):

```
mongodb+srv://mongouser:mongopass123@cluster0.xxxxx.mongodb.net/backend_assignment?retryWrites=true&w=majority
```

---

## STEP 2: UPDATE .env FILE

**File location:** `c:\Users\kalti\Downloads\backend-developer-assignment\backend\.env`

**Content to add:**
```env
MONGODB_URI=mongodb+srv://mongouser:mongopass123@cluster0.xxxxx.mongodb.net/backend_assignment?retryWrites=true&w=majority
JWT_SECRET=your_super_secret_jwt_key_for_testing
JWT_EXPIRY=7d
NODE_ENV=development
PORT=5000
CORS_ORIGIN=http://localhost:3000
```

Replace `cluster0.xxxxx` with your actual cluster name!

---

## STEP 3: RUN BACKEND

**Terminal 1 - Backend Server**

```powershell
cd "c:\Users\kalti\Downloads\backend-developer-assignment\backend"
npm start
```

**Expected output:**
```
✅ Server running on port 5000
📚 API Documentation: http://localhost:5000/api-docs
🏥 Health Check: http://localhost:5000/api/v1/health
MongoDB Connected: cluster0.xxxxx.mongodb.net
```

**✅ KEEP THIS TERMINAL OPEN**

---

## STEP 4: RUN FRONTEND

**Terminal 2 - Frontend Server**

```powershell
cd "c:\Users\kalti\Downloads\backend-developer-assignment\frontend"
npm install
npm start
```

**Expected output:**
```
Compiled successfully!

You can now view app in the browser.

  Local:            http://localhost:3000
```

**Browser should open automatically to http://localhost:3000** ✅

---

## STEP 5: TEST THE APPLICATION

### Access URLs:

**Frontend:** http://localhost:3000
**API Docs:** http://localhost:5000/api-docs
**Health Check:** http://localhost:5000/api/v1/health

---

## TEST SCENARIO 1: REGISTER NEW ACCOUNT

1. Go to http://localhost:3000
2. Click "Register"
3. Fill in:
   - Full Name: `Test User`
   - Email: `test@example.com`
   - Password: `password123`
4. Click "Register"
5. ✅ Should log in automatically

---

## TEST SCENARIO 2: CREATE TASK

1. You're now on Dashboard
2. Click "Create Task"
3. Fill in:
   - Title: `My First Task`
   - Description: `Testing the application`
   - Due Date: Pick any date
   - Status: `pending`
   - Priority: `medium`
4. Click "Create Task"
5. ✅ Task appears in list

---

## TEST SCENARIO 3: FILTER TASKS

1. Click "Status Filter" dropdown
2. Select "pending"
3. ✅ Only pending tasks show
4. Click "Priority Filter" dropdown
5. Select "medium"
6. ✅ Only medium priority tasks show
7. Click "Clear Filters"
8. ✅ All tasks show again

---

## TEST SCENARIO 4: EDIT TASK

1. Click "Edit" button on any task
2. Change title to: `Updated Task Title`
3. Click "Update Task"
4. ✅ Task title updated

---

## TEST SCENARIO 5: DELETE TASK

1. Click "Delete" button on any task
2. ✅ Task removed from list

---

## TEST SCENARIO 6: TEST API ENDPOINTS

1. Go to http://localhost:5000/api-docs
2. You'll see all 8 endpoints
3. Click any endpoint to expand
4. Click "Try it out" button
5. Fill in parameters (if needed)
6. Click "Execute"
7. ✅ See response data

---

## TEST SCENARIO 7: LOGOUT

1. Click "Logout" button
2. ✅ Redirected to login page
3. You're logged out

---

## TROUBLESHOOTING

### Backend Won't Start

**Error:** `querySrv ENOTFOUND`

```powershell
# Check .env file
type backend\.env

# Should see your MongoDB connection string
# Make sure username, password, and cluster name are correct
```

**Solution:** Edit `.env` with correct connection string

---

### Frontend Won't Install

**Error:** `npm ERR!`

```powershell
# Delete node_modules and package-lock.json
cd frontend
rm -r node_modules
rm package-lock.json

# Try again
npm install
npm start
```

---

### Port Already in Use

**Error:** `EADDRINUSE: address already in use :::3000`

```powershell
# Kill process on port 3000
npx kill-port 3000

# Then start frontend again
npm start
```

---

### Database Connection Error

**Error:** `MongoAuthError`

```powershell
# Check connection string in .env
# Make sure:
# 1. Username is correct
# 2. Password is correct
# 3. Cluster name is correct
# 4. IP whitelist includes 0.0.0.0/0 in MongoDB Atlas
```

---

## QUICK REFERENCE

| Command | Purpose |
|---------|---------|
| `npm install` | Install dependencies |
| `npm start` | Start server/app |
| `npm stop` | Stop server/app (Ctrl+C) |
| `curl http://localhost:5000/api/v1/health` | Test API |

---

## URLS TO REMEMBER

```
Frontend:       http://localhost:3000
Backend API:    http://localhost:5000
API Docs:       http://localhost:5000/api-docs
Health Check:   http://localhost:5000/api/v1/health
```

---

## FILE LOCATIONS

```
Backend .env:    c:\Users\kalti\Downloads\backend-developer-assignment\backend\.env
Backend Code:    c:\Users\kalti\Downloads\backend-developer-assignment\backend\src\
Frontend Code:   c:\Users\kalti\Downloads\backend-developer-assignment\frontend\src\
Docs:            c:\Users\kalti\Downloads\backend-developer-assignment\
```

---

## COMPLETE STARTUP SEQUENCE

```
1. PowerShell Window 1:
   cd "c:\Users\kalti\Downloads\backend-developer-assignment\backend"
   npm start
   → Wait for "Server running on port 5000"

2. PowerShell Window 2:
   cd "c:\Users\kalti\Downloads\backend-developer-assignment\frontend"
   npm install
   npm start
   → Wait for "Compiled successfully"

3. Browser opens to http://localhost:3000
   → Register → Login → Create Tasks

4. Test API at http://localhost:5000/api-docs
```

---

## FINAL CHECKLIST

Before running:
- [ ] MongoDB Atlas account created
- [ ] Connection string copied to `.env`
- [ ] Both terminals ready
- [ ] Browser ready

After running:
- [ ] Backend running on port 5000
- [ ] Frontend running on port 3000
- [ ] Can register new account
- [ ] Can create and manage tasks
- [ ] API docs accessible at /api-docs

---

## 📞 NEED HELP?

**Backend won't connect:**
- Check `.env` MongoDB URI
- Verify IP whitelist in MongoDB Atlas

**Frontend won't connect to API:**
- Verify backend is running on http://localhost:5000
- Check browser console for errors

**Specific error?**
- Search error in `SETUP_GUIDE.md`
- Check `README.md` for details

---

## 🎉 YOU'RE READY!

Just follow the commands above and you'll have a working application!

**Questions?** See `START_HERE.md` for detailed step-by-step guide.

Happy deploying! 🚀
