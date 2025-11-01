# 🚀 Render Deployment - Separate Services (Manual Setup)

Since blueprints can be unreliable, use this guide to deploy each service separately.

---

## 📋 Prerequisites

1. **Push code to GitHub first** (see GitHub push instructions below)
2. Create Render account at https://render.com
3. Have your GitHub repo URL ready

---

## Step 1: Deploy PostgreSQL Database

1. Go to https://dashboard.render.com
2. Click **"New +"** → **"PostgreSQL"**
3. Configure:
   - **Name:** `ma-deals-postgres`
   - **Database:** `ma_deals` (or leave default)
   - **User:** Leave default
   - **Region:** Choose closest to you
   - **Plan:** Free
4. Click **"Create Database"**
5. **IMPORTANT:** Copy the **Internal Database URL** (starts with `postgres://`)
   - Format: `postgres://user:password@hostname:port/database`

---

## Step 2: Deploy Redis

1. Click **"New +"** → **"Redis"**
2. Configure:
   - **Name:** `ma-deals-redis`
   - **Plan:** Free
   - **Region:** Same as database
3. Click **"Create Redis"**
4. Copy the **Redis Connection URL**

---

## Step 3: Deploy Backend Service

1. Click **"New +"** → **"Web Service"**
2. Connect your GitHub repository
3. Configure Backend:

   **Basic Settings:**
   - **Name:** `ma-deals-backend`
   - **Region:** Same as database
   - **Branch:** `main` (or your default branch)
   - **Root Directory:** Leave empty (or `./`)
   - **Runtime:** `Python 3`
   - **Build Command:** `pip install --upgrade pip && pip install -r backend/requirements.txt`
   - **Start Command:** `python -m uvicorn backend.api.main:app --host 0.0.0.0 --port $PORT`
   - **Plan:** Free

   **Environment Variables:**
   Add these one by one:
   ```
   PYTHONUNBUFFERED = 1
   DATABASE_URL = [paste PostgreSQL Internal URL from Step 1]
   REDIS_URL = [paste Redis URL from Step 2]
   CORS_ORIGINS = *
   ```

4. Click **"Create Web Service"**
5. Wait for build (~5 minutes)
6. Copy your backend URL: `https://ma-deals-backend.onrender.com` (or similar)

---

## Step 4: Deploy Frontend Service

1. Click **"New +"** → **"Web Service"**
2. Connect same GitHub repository
3. Configure Frontend:

   **Basic Settings:**
   - **Name:** `ma-deals-frontend`
   - **Region:** Same as backend
   - **Branch:** `main`
   - **Root Directory:** `frontend`
   - **Runtime:** `Node`
   - **Build Command:** `npm install && npm run build && npm install -g serve`
   - **Start Command:** `serve -s dist -l $PORT`
   - **Plan:** Free

   **Environment Variables:**
   ```
   NODE_VERSION = 20.0.0
   VITE_API_BASE_URL = [paste your backend URL from Step 3]
   ```

4. Click **"Create Web Service"**
5. Wait for build (~3-5 minutes)

---

## Step 5: Test Deployment

### Test Backend:
```bash
# Health check
curl https://your-backend-name.onrender.com/health
# Should return: {"status": "ok"}

# Ingest data
curl -X POST "https://your-backend-name.onrender.com/ingest?limit=10&mock=true"
```

### Test Frontend:
- Visit your frontend URL
- Should show the M&A Analyzer interface
- API status should show "ok"

---

## 🔧 Important Configuration Details

### Backend Environment Variables:
```
PYTHONUNBUFFERED=1
DATABASE_URL=postgres://[your-postgres-url]
REDIS_URL=redis://[your-redis-url]
CORS_ORIGINS=*
```

### Frontend Environment Variables:
```
NODE_VERSION=20.0.0
VITE_API_BASE_URL=https://your-backend-name.onrender.com
```

### Database URL Format:
If Render gives you `postgres://`, it should work. If not, change to:
- `postgresql://user:pass@host:port/db` (our code handles this automatically)

---

## 🐛 Troubleshooting

### Backend won't start:
1. Check build logs for errors
2. Verify `DATABASE_URL` is set correctly
3. Ensure PostgreSQL is running
4. Check that `requirements.txt` installs correctly

### Frontend can't connect:
1. Update `VITE_API_BASE_URL` with exact backend URL
2. Check backend is running (test `/health` endpoint)
3. Verify CORS is configured (we allow all origins)

### Database connection errors:
1. Verify you used the **Internal Database URL** (not external)
2. Database must be in same region as backend
3. Check database is running (green status)

---

## ✅ Success Checklist

- [ ] PostgreSQL database created and running
- [ ] Redis instance created and running
- [ ] Backend service builds successfully
- [ ] Backend health endpoint returns `{"status": "ok"}`
- [ ] Frontend builds successfully
- [ ] Frontend loads and shows API status "ok"
- [ ] Can ingest companies via API
- [ ] Can generate pairs via API

---

## 📝 Notes

- **Free tier services sleep** after 15 minutes of inactivity
- First request wakes them up (~30 seconds)
- First deployment takes 5-10 minutes
- Auto-deploy is ON by default (updates on git push)

---

Good luck! 🚀

