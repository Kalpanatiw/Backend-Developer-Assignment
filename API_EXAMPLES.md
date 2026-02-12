# API Examples & Curl Commands

## Base URL
```
http://localhost:5000/api/v1
```

---

## Authentication Examples

### 1. Register User

**cURL:**
```bash
curl -X POST http://localhost:5000/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "fullName": "John Doe",
    "email": "john@example.com",
    "password": "password123"
  }'
```

**JavaScript (Fetch):**
```javascript
fetch('http://localhost:5000/api/v1/auth/register', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    fullName: 'John Doe',
    email: 'john@example.com',
    password: 'password123'
  })
})
.then(res => res.json())
.then(data => {
  localStorage.setItem('token', data.data.token);
  console.log('Registered:', data);
});
```

**Response:**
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

---

### 2. Login User

**cURL:**
```bash
curl -X POST http://localhost:5000/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "password123"
  }'
```

**JavaScript (Fetch):**
```javascript
fetch('http://localhost:5000/api/v1/auth/login', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    email: 'john@example.com',
    password: 'password123'
  })
})
.then(res => res.json())
.then(data => {
  localStorage.setItem('token', data.data.token);
  console.log('Logged in:', data);
});
```

---

### 3. Get Current User

**cURL:**
```bash
curl -X GET http://localhost:5000/api/v1/auth/me \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

**JavaScript (Fetch):**
```javascript
const token = localStorage.getItem('token');
fetch('http://localhost:5000/api/v1/auth/me', {
  headers: { 'Authorization': `Bearer ${token}` }
})
.then(res => res.json())
.then(data => console.log('User:', data));
```

---

## Task Management Examples

### 4. Get All Tasks

**cURL - Get all tasks:**
```bash
curl -X GET http://localhost:5000/api/v1/tasks \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

**cURL - With filters:**
```bash
curl -X GET "http://localhost:5000/api/v1/tasks?status=pending&priority=high" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

**JavaScript:**
```javascript
const token = localStorage.getItem('token');

// Get all tasks
fetch('http://localhost:5000/api/v1/tasks', {
  headers: { 'Authorization': `Bearer ${token}` }
})
.then(res => res.json())
.then(data => console.log('Tasks:', data.data));

// Get with filters
fetch('http://localhost:5000/api/v1/tasks?status=pending&priority=high', {
  headers: { 'Authorization': `Bearer ${token}` }
})
.then(res => res.json())
.then(data => console.log('Filtered tasks:', data.data));
```

**Query Parameters:**
- `status`: pending, in-progress, completed
- `priority`: low, medium, high
- `sortBy`: -createdAt (descending by default)

---

### 5. Create Task

**cURL:**
```bash
curl -X POST http://localhost:5000/api/v1/tasks \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Complete assignment",
    "description": "Finish backend developer task",
    "status": "in-progress",
    "priority": "high",
    "dueDate": "2023-10-20"
  }'
```

**JavaScript:**
```javascript
const token = localStorage.getItem('token');

fetch('http://localhost:5000/api/v1/tasks', {
  method: 'POST',
  headers: {
    'Authorization': `Bearer ${token}`,
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({
    title: 'Complete assignment',
    description: 'Finish backend developer task',
    status: 'in-progress',
    priority: 'high',
    dueDate: '2023-10-20'
  })
})
.then(res => res.json())
.then(data => console.log('Created task:', data.data));
```

**Response:**
```json
{
  "success": true,
  "message": "Task created successfully",
  "data": {
    "_id": "65a1234567890abcdef12346",
    "title": "Complete assignment",
    "description": "Finish backend developer task",
    "status": "in-progress",
    "priority": "high",
    "userId": "65a1234567890abcdef12345",
    "dueDate": "2023-10-20T00:00:00Z",
    "createdAt": "2023-10-15T10:30:00Z",
    "updatedAt": "2023-10-15T10:30:00Z"
  }
}
```

---

### 6. Get Task by ID

**cURL:**
```bash
curl -X GET http://localhost:5000/api/v1/tasks/65a1234567890abcdef12346 \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

**JavaScript:**
```javascript
const token = localStorage.getItem('token');
const taskId = '65a1234567890abcdef12346';

fetch(`http://localhost:5000/api/v1/tasks/${taskId}`, {
  headers: { 'Authorization': `Bearer ${token}` }
})
.then(res => res.json())
.then(data => console.log('Task:', data.data));
```

---

### 7. Update Task

**cURL:**
```bash
curl -X PUT http://localhost:5000/api/v1/tasks/65a1234567890abcdef12346 \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -H "Content-Type: application/json" \
  -d '{
    "status": "completed",
    "priority": "medium"
  }'
```

**JavaScript:**
```javascript
const token = localStorage.getItem('token');
const taskId = '65a1234567890abcdef12346';

fetch(`http://localhost:5000/api/v1/tasks/${taskId}`, {
  method: 'PUT',
  headers: {
    'Authorization': `Bearer ${token}`,
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({
    status: 'completed',
    priority: 'medium'
  })
})
.then(res => res.json())
.then(data => console.log('Updated task:', data.data));
```

---

### 8. Delete Task

**cURL:**
```bash
curl -X DELETE http://localhost:5000/api/v1/tasks/65a1234567890abcdef12346 \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

**JavaScript:**
```javascript
const token = localStorage.getItem('token');
const taskId = '65a1234567890abcdef12346';

fetch(`http://localhost:5000/api/v1/tasks/${taskId}`, {
  method: 'DELETE',
  headers: { 'Authorization': `Bearer ${token}` }
})
.then(res => res.json())
.then(data => console.log('Response:', data));
```

---

## Common Response Codes

| Code | Meaning | Example |
|------|---------|---------|
| 200 | Success | Task retrieved/updated |
| 201 | Created | User registered/Task created |
| 400 | Bad Request | Invalid data |
| 401 | Unauthorized | Missing/invalid token |
| 403 | Forbidden | Don't own resource |
| 404 | Not Found | Task/User doesn't exist |
| 500 | Server Error | Database error |

---

## Error Response Examples

### Validation Error (400)
```json
{
  "success": false,
  "message": "Validation error",
  "errors": [
    {
      "field": "email",
      "message": "must be a valid email"
    }
  ]
}
```

### Unauthorized (401)
```json
{
  "success": false,
  "message": "No token provided. Authorization denied"
}
```

### Not Found (404)
```json
{
  "success": false,
  "message": "Task not found"
}
```

---

## Tips

1. **Save token after login** for subsequent requests
2. **Include Authorization header** for all protected endpoints
3. **Use Postman** for easier testing
4. **Check Swagger UI** at `/api-docs` for interactive testing
5. **Decode JWT** at https://jwt.io to verify token claims

---

## Testing Script

Save as `test-api.js`:

```javascript
const API = 'http://localhost:5000/api/v1';
let token = '';

async function testAPI() {
  try {
    // Register
    console.log('📝 Registering user...');
    let res = await fetch(`${API}/auth/register`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        fullName: 'Test User',
        email: `test${Date.now()}@example.com`,
        password: 'password123'
      })
    });
    let data = await res.json();
    token = data.data.token;
    console.log('✅ Registered:', data.data.user.email);

    // Create task
    console.log('📝 Creating task...');
    res = await fetch(`${API}/tasks`, {
      method: 'POST',
      headers: {
        'Authorization': `Bearer ${token}`,
        'Content-Type': 'application/json'
      },
      body: JSON.stringify({
        title: 'Test Task',
        description: 'Testing the API',
        priority: 'high'
      })
    });
    data = await res.json();
    console.log('✅ Created task:', data.data._id);

    // Get tasks
    console.log('📝 Getting tasks...');
    res = await fetch(`${API}/tasks`, {
      headers: { 'Authorization': `Bearer ${token}` }
    });
    data = await res.json();
    console.log('✅ Found tasks:', data.count);

  } catch (error) {
    console.error('❌ Error:', error);
  }
}

testAPI();
```

Run with:
```bash
node test-api.js
```

---

**Happy Testing!** 🎉
