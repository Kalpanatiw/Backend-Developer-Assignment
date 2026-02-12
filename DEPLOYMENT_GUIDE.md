# DEPLOYMENT & SCALABILITY GUIDE

## 🚀 Production Deployment

### Pre-Deployment Checklist

- [ ] All tests passing
- [ ] Environment variables configured
- [ ] MongoDB production instance ready
- [ ] JWT_SECRET is strong and unique
- [ ] CORS_ORIGIN set to production domain
- [ ] API documentation reviewed
- [ ] Error logging configured
- [ ] Backup strategy in place

---

## Deployment Options

### Option 1: Heroku (Free tier available)

#### Backend Deployment

1. **Install Heroku CLI**
   ```bash
   npm install -g heroku
   heroku login
   ```

2. **Create Heroku app**
   ```bash
   cd backend
   heroku create your-app-name
   ```

3. **Set environment variables**
   ```bash
   heroku config:set MONGODB_URI=your_connection_string
   heroku config:set JWT_SECRET=your_secret_key
   heroku config:set NODE_ENV=production
   ```

4. **Deploy**
   ```bash
   git push heroku main
   ```

#### Frontend Deployment (Vercel)

1. **Push to GitHub**
   ```bash
   git add .
   git commit -m "Initial commit"
   git push origin main
   ```

2. **Deploy to Vercel**
   - Go to https://vercel.com
   - Connect GitHub repository
   - Set environment variables
   - Deploy

---

### Option 2: Docker Deployment

#### Backend Dockerfile

```dockerfile
FROM node:18-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install --production

COPY . .

EXPOSE 5000

CMD ["npm", "start"]
```

#### Frontend Dockerfile

```dockerfile
FROM node:18-alpine AS builder

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

RUN npm run build

FROM nginx:alpine

COPY --from=builder /app/build /usr/share/nginx/html
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
```

#### Build and Run

```bash
# Backend
docker build -t backend-api .
docker run -p 5000:5000 -e MONGODB_URI=your_uri backend-api

# Frontend
docker build -t frontend-app .
docker run -p 80:80 frontend-app
```

---

### Option 3: AWS Deployment

#### EC2 Instance Setup

1. **Create EC2 instance**
   - Ubuntu 20.04 LTS
   - t2.micro (eligible for free tier)

2. **Install Node.js**
   ```bash
   curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
   sudo apt-get install -y nodejs
   ```

3. **Install MongoDB**
   ```bash
   wget -qO - https://www.mongodb.org/static/pgp/server-6.0.asc | sudo apt-key add -
   sudo apt-get install -y mongodb-server
   ```

4. **Clone and deploy**
   ```bash
   git clone your-repo-url
   cd backend
   npm install
   npm start
   ```

5. **Use PM2 for process management**
   ```bash
   sudo npm install -g pm2
   pm2 start src/index.js --name "api"
   pm2 startup
   pm2 save
   ```

---

## 🔧 Scalability Enhancements

### 1. Caching (Redis)

```bash
npm install redis
```

**Implementation:**

```javascript
const redis = require('redis');
const client = redis.createClient();

// Cache tasks
app.get('/api/v1/tasks', async (req, res) => {
  const cacheKey = `tasks:${req.user.id}`;
  
  // Check cache first
  client.get(cacheKey, async (err, cachedData) => {
    if (cachedData) {
      return res.json(JSON.parse(cachedData));
    }
    
    // Fetch from database
    const tasks = await Task.find({ userId: req.user.id });
    
    // Cache for 5 minutes
    client.setex(cacheKey, 300, JSON.stringify(tasks));
    
    res.json(tasks);
  });
});
```

### 2. Database Indexing

```javascript
// Add to User.js schema
userSchema.index({ email: 1 });

// Add to Task.js schema
taskSchema.index({ userId: 1 });
taskSchema.index({ status: 1 });
taskSchema.index({ createdAt: -1 });
```

### 3. Load Balancing (Nginx)

```nginx
upstream backend {
  server 127.0.0.1:5001;
  server 127.0.0.1:5002;
  server 127.0.0.1:5003;
}

server {
  listen 80;
  server_name api.example.com;

  location / {
    proxy_pass http://backend;
    proxy_http_version 1.1;
    proxy_set_header Upgrade $http_upgrade;
    proxy_set_header Connection 'upgrade';
  }
}
```

### 4. Logging with Winston

```bash
npm install winston
```

```javascript
const winston = require('winston');

const logger = winston.createLogger({
  level: 'info',
  format: winston.format.json(),
  transports: [
    new winston.transports.File({ filename: 'error.log', level: 'error' }),
    new winston.transports.File({ filename: 'combined.log' })
  ]
});

// Use in code
logger.info('Task created', { taskId, userId });
logger.error('Database error', { error });
```

### 5. Rate Limiting

```bash
npm install express-rate-limit
```

```javascript
const rateLimit = require('express-rate-limit');

const limiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 100 // limit each IP to 100 requests per windowMs
});

app.use('/api/', limiter);
```

### 6. Compression

```bash
npm install compression
```

```javascript
const compression = require('compression');
app.use(compression());
```

---

## 📊 Microservices Architecture

### Recommended Structure

```
├── auth-service/
│   ├── register endpoint
│   ├── login endpoint
│   └── token validation
│
├── task-service/
│   ├── task CRUD
│   ├── filtering
│   └── sorting
│
├── notification-service/
│   ├── send emails
│   └── send notifications
│
└── api-gateway/
    ├── route to services
    └── aggregate responses
```

### Communication

- **Synchronous:** REST API calls
- **Asynchronous:** Message queues (RabbitMQ, Kafka)

---

## 📈 Performance Monitoring

### Application Performance Monitoring (APM)

```bash
npm install elastic-apm-node
```

```javascript
const apm = require('elastic-apm-node').start({
  serviceName: 'backend-api',
  serverUrl: 'http://localhost:8200'
});
```

### Monitoring Tools

- **New Relic:** Application performance
- **DataDog:** Infrastructure & logs
- **Prometheus:** Metrics collection
- **Grafana:** Metrics visualization

---

## 🔐 Security Hardening

### Environment-Specific Configuration

**.env.production:**
```
NODE_ENV=production
JWT_SECRET=very_strong_secret_key_minimum_32_chars
JWT_EXPIRY=1d
MONGODB_URI=mongodb+srv://prod_user:strong_password@prod-cluster.mongodb.net/prod_db
CORS_ORIGIN=https://yourdomain.com
RATE_LIMIT_ENABLED=true
RATE_LIMIT_WINDOW=15
RATE_LIMIT_MAX=100
```

### Security Headers

```javascript
const helmet = require('helmet');
app.use(helmet());

// Additional headers
app.use((req, res, next) => {
  res.setHeader('X-Content-Type-Options', 'nosniff');
  res.setHeader('X-Frame-Options', 'DENY');
  res.setHeader('X-XSS-Protection', '1; mode=block');
  next();
});
```

### HTTPS/SSL

```javascript
const https = require('https');
const fs = require('fs');

const options = {
  key: fs.readFileSync('private-key.pem'),
  cert: fs.readFileSync('certificate.pem')
};

https.createServer(options, app).listen(443);
```

---

## 🔄 CI/CD Pipeline

### GitHub Actions Example

**.github/workflows/deploy.yml:**

```yaml
name: Deploy

on:
  push:
    branches: [ main ]

jobs:
  deploy:
    runs-on: ubuntu-latest
    
    steps:
    - uses: actions/checkout@v2
    
    - name: Install dependencies
      run: npm install
    
    - name: Run tests
      run: npm test
    
    - name: Deploy to Heroku
      uses: akhileshns/heroku-deploy@v3.12.12
      with:
        heroku_api_key: ${{ secrets.HEROKU_API_KEY }}
        heroku_app_name: "your-app-name"
```

---

## 📊 Database Scaling

### Replication Set (MongoDB Atlas)

- Primary node for writes
- Secondary nodes for reads
- Automatic failover

### Sharding

For large datasets:
```javascript
// Shard by userId for better distribution
// Automatically handles growth
```

---

## Cost Optimization

| Service | Free Tier | Cost |
|---------|-----------|------|
| MongoDB Atlas | 512MB storage | $57+/month |
| Heroku | 1000 hours | $7+/month |
| Vercel | 100GB bandwidth | $20+/month |
| AWS EC2 | 750 hours | $10-50/month |

---

## Monitoring Checklist

- [ ] CPU usage < 70%
- [ ] Memory usage < 80%
- [ ] Response time < 200ms
- [ ] Error rate < 1%
- [ ] Uptime > 99.5%
- [ ] Database queries optimized
- [ ] Cache hit ratio > 80%

---

## Disaster Recovery

### Backup Strategy

```bash
# MongoDB backup
mongodump --uri "your_connection_string" --out ./backup

# AWS S3 backup
aws s3 cp ./backup s3://your-bucket/ --recursive
```

### Recovery Plan

1. **RTO (Recovery Time Objective):** < 1 hour
2. **RPO (Recovery Point Objective):** < 1 day
3. **Test backups:** Monthly
4. **Document procedure:** Have runbook ready

---

## Go-Live Checklist

- [ ] Load testing completed (>1000 concurrent users)
- [ ] Security audit passed
- [ ] Backup system working
- [ ] Monitoring configured
- [ ] Team trained
- [ ] Rollback plan ready
- [ ] Customer communication ready
- [ ] Support team briefed

---

**Ready to scale?** Start with Option 1 (Heroku) for quick deployment, then move to Docker/Kubernetes as you grow.
