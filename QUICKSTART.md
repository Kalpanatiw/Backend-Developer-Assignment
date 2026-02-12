# 🚀 QUICK START GUIDE

## 5-Minute Setup

### Prerequisites
- ✅ Node.js installed
- ✅ MongoDB Atlas account
- ✅ MongoDB connection string ready

### Backend (Terminal 1)

```bash
# 1. Navigate to backend
cd backend

# 2. Install dependencies
npm install

# 3. Create .env file
cp .env.example .env

# 4. Edit .env - Update these values:
# MONGODB_URI=your_connection_string
# JWT_SECRET=any_random_string

# 5. Start server
npm start
```

**✅ Server running on http://localhost:5000**

### Frontend (Terminal 2)

```bash
# 1. Navigate to frontend
cd frontend

# 2. Install dependencies
npm install

# 3. Start React app
npm start
```

**✅ App running on http://localhost:3000**

---

## 🎯 First Steps

1. **Open browser:** `http://localhost:3000`
2. **Register:** Create new account
3. **Login:** Use your credentials
4. **Create Task:** Add your first task
5. **Manage Tasks:** Edit, delete, filter tasks

---

## 📚 Key Endpoints

| Method | Endpoint | Requires Auth |
|--------|----------|---------------|
| POST | `/api/v1/auth/register` | ❌ |
| POST | `/api/v1/auth/login` | ❌ |
| GET | `/api/v1/auth/me` | ✅ |
| GET | `/api/v1/tasks` | ✅ |
| POST | `/api/v1/tasks` | ✅ |
| PUT | `/api/v1/tasks/:id` | ✅ |
| DELETE | `/api/v1/tasks/:id` | ✅ |

---

## 📖 Documentation Files

- **README.md** - Complete documentation & API reference
- **SETUP_GUIDE.md** - Detailed step-by-step setup
- **Postman_Collection.json** - Ready-to-use API testing

---

## ❓ Troubleshooting

**Problem:** Can't connect to MongoDB
- ✅ Check connection string in .env
- ✅ Verify IP whitelist in MongoDB Atlas

**Problem:** CORS error
- ✅ Ensure backend running on port 5000
- ✅ Frontend on port 3000

**Problem:** Port already in use
- ✅ Change port in .env or backend/src/index.js

---

## 🎓 Learning Path

1. **Day 1:** Setup & Test API
2. **Day 2:** Understand database schema
3. **Day 3:** Explore authentication flow
4. **Day 4:** Review frontend components
5. **Day 5:** Implement additional features

---

**Questions?** See README.md for detailed documentation.

**Happy Coding!** 🚀
