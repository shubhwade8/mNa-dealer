# 🚀 M&A Analyzer - Render Deployment Guide

This guide will walk you through deploying your M&A Analyzer application on Render step-by-step.

## 📋 Pre-Deployment Checklist

### ✅ Prerequisites
- [x] GitHub account with your code pushed to a repository
- [x] Render account (sign up at https://render.com)
- [x] All code fixes applied (already done!)
- [x] `render.yaml` file in root directory (already configured!)

### ✅ Verify Your Repository Structure
```
MandA_analyzer-main/
├── backend/
│   ├── api/
│   │   └── main.py
│   ├── models/
│   ├── requirements.txt
│   └── ...
├── frontend/
│   ├── src/
│   ├── package.json
│   └── ...
├── render.yaml          ← Deployment config
└── README.md
```

---

## 🎯 Step-by-Step Deployment

### Step 1: Push to GitHub (if not already done)

```bash
# Initialize git if needed
git init

# Add all files
git add .

# Commit
git commit -m "Ready for Render deployment"

# Add your GitHub remote (replace with your repo URL)
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git

# Push to GitHub
git push -u origin main
```

### Step 2: Create Render Account & New Blueprint

1. **Go to Render Dashboard**
   - Visit https://dashboard.render.com
   - Sign up or log in

2. **Create New Blueprint**
   - Click "New +" → "Blueprint"
   - Connect your GitHub repository
   - Render will automatically detect `render.yaml`

3. **Render Will Create:**
   - ✅ Backend Web Service (Python)
   - ✅ Frontend Web Service (Node.js)
   - ✅ PostgreSQL Database
   - ✅ Redis Instance

### Step 3: Update Service URLs (Important!)

After deployment, you'll need to update the frontend API URL:

1. **Get Backend URL:**
   - Go to your backend service in Render dashboard
   - Copy the service URL (e.g., `https://ma-deals-backend-xxxx.onrender.com`)

2. **Update Frontend Environment:**
   - Go to frontend service → "Environment" tab
   - Update `VITE_API_BASE_URL` to your actual backend URL
   - Or update it in `render.yaml` before deployment

### Step 4: Monitor Initial Deployment

1. **Watch Build Logs:**
   - Click on each service (Backend, Frontend)
   - Watch the "Logs" tab for build progress
   - First deployment takes ~5-10 minutes

2. **Check Health Endpoints:**
   - Backend: `https://your-backend-url.onrender.com/health`
   - Should return: `{"status": "ok"}`

### Step 5: Seed Initial Data

Once backend is running:

1. **Ingest Company Data:**
   ```bash
   # Via API endpoint
   curl -X POST https://your-backend-url.onrender.com/ingest?limit=50&mock=true
   ```

2. **Or via Render Shell:**
   - Go to Backend service → "Shell" tab
   - Run: `python -m backend.ingest --limit 50`

---

## 🔧 Configuration Details

### Backend Service
- **Build Command:** `pip install --upgrade pip && pip install -r backend/requirements.txt`
- **Start Command:** `python -m uvicorn backend.api.main:app --host 0.0.0.0 --port $PORT`
- **Environment Variables:**
  - `PYTHONUNBUFFERED=1`
  - `DATABASE_URL` (auto-set from Postgres)
  - `REDIS_URL` (auto-set from Redis)

### Frontend Service
- **Build Command:** `cd frontend && npm install && npm run build && npm install -g serve`
- **Start Command:** `serve -s frontend/dist -l $PORT`
- **Environment Variables:**
  - `VITE_API_BASE_URL` (update with your backend URL)
  - `NODE_VERSION=20.0.0`

### Database
- **PostgreSQL** (managed)
- Auto-configured via `DATABASE_URL`
- Tables auto-created on first startup

---

## 🧪 Testing Your Deployment

### 1. Test Backend Health
```bash
curl https://your-backend-url.onrender.com/health
# Expected: {"status": "ok"}
```

### 2. Test Data Ingestion
```bash
curl -X POST "https://your-backend-url.onrender.com/ingest?limit=10&mock=true"
# Expected: {"requested": 10, "processed": 10, "errors": []}
```

### 3. Test Pair Generation
```bash
curl "https://your-backend-url.onrender.com/pairs?acquirer=AAPL&top=5"
# Expected: JSON with ranked target pairs
```

### 4. Test Frontend
- Visit your frontend URL
- Check that API connection shows "ok" status
- Try entering an acquirer ticker and generating pairs

---

## 🐛 Troubleshooting

### Issue: Backend won't start

**Symptoms:** Service shows "Failed" status

**Solutions:**
1. Check build logs for Python errors
2. Verify `requirements.txt` has all dependencies
3. Check if PostgreSQL connection string is correct
4. Ensure `init_db()` runs successfully (check logs)

**Common Fixes:**
```bash
# Check if database tables exist
# In Render Shell, run:
python -c "from backend.db import init_db; init_db()"
```

### Issue: Frontend shows "API offline"

**Symptoms:** Frontend can't connect to backend

**Solutions:**
1. Verify `VITE_API_BASE_URL` is set correctly in frontend environment
2. Check CORS settings (already configured to allow all origins)
3. Ensure backend is running and healthy
4. Check browser console for CORS errors

**Fix:**
```bash
# Update frontend environment variable
# In Render dashboard → Frontend → Environment
VITE_API_BASE_URL=https://your-actual-backend-url.onrender.com
```

### Issue: Database connection errors

**Symptoms:** `psycopg2.OperationalError` or connection timeouts

**Solutions:**
1. Verify PostgreSQL service is running
2. Check `DATABASE_URL` environment variable
3. Render auto-handles `postgres://` → `postgresql://` conversion
4. Ensure database is in same region as backend

### Issue: Build fails on "Module not found"

**Symptoms:** Import errors during build

**Solutions:**
- Already fixed! All imports use absolute paths (`backend.module`)
- If still occurs, verify Python path is set correctly

### Issue: Free tier services sleeping

**Symptoms:** Services show "Your service is sleeping" message

**Solutions:**
- Free tier services sleep after 15 minutes of inactivity
- First request wakes them up (takes ~30 seconds)
- Consider upgrading to paid tier for always-on

---

## 📊 Monitoring & Maintenance

### Check Application Logs
1. Go to Render Dashboard
2. Click on service (Backend/Frontend)
3. Click "Logs" tab
4. Monitor for errors

### Database Management
1. Go to PostgreSQL service
2. Click "Connect" → "External Connection"
3. Use provided connection string for external tools

### Update Application
1. Push changes to GitHub
2. Render auto-deploys (if auto-deploy enabled)
3. Or manually trigger: Service → "Manual Deploy"

---

## 🎯 Post-Deployment Tasks

### 1. Update README with Live URLs
```markdown
- Backend API: https://your-backend-url.onrender.com
- Frontend: https://your-frontend-url.onrender.com
- API Docs: https://your-backend-url.onrender.com/docs
```

### 2. Test Full Workflow
1. ✅ Ingest companies (via `/ingest` endpoint)
2. ✅ Generate pairs (via `/pairs?acquirer=AAPL`)
3. ✅ Run DCF valuation (via `/api/valuations/{pair_id}/dcf`)
4. ✅ Generate deal brief PDF (via `/api/deal-brief/{pair_id}`)

### 3. Set Up Custom Domain (Optional)
1. Go to service → "Settings" → "Custom Domains"
2. Add your domain
3. Update DNS records as instructed

---

## 🚀 Quick Start Commands

### Local Testing (Before Deploying)
```bash
# Backend
cd backend
pip install -r requirements.txt
python -m uvicorn backend.api.main:app --reload

# Frontend
cd frontend
npm install
npm run dev
```

### After Deployment - Test Endpoints
```bash
# Health check
curl https://your-backend.onrender.com/health

# Ingest data
curl -X POST "https://your-backend.onrender.com/ingest?limit=20&mock=true"

# Get pairs
curl "https://your-backend.onrender.com/pairs?acquirer=AAPL&top=10"
```

---

## 📝 Important Notes

1. **Free Tier Limitations:**
   - Services sleep after 15 min inactivity
   - Limited build minutes per month
   - Database has size limits

2. **Security:**
   - CORS is configured to allow all origins (for demo)
   - For production, restrict CORS origins
   - Consider adding authentication

3. **Performance:**
   - First cold start takes ~30 seconds
   - Database indexes are auto-created
   - Consider upgrading for better performance

4. **Backups:**
   - Render auto-backs up PostgreSQL
   - Can enable manual backups in database settings

---

## 🎉 You're All Set!

Your M&A Analyzer should now be live on Render. Access it via:
- **Frontend:** `https://your-frontend-url.onrender.com`
- **Backend API:** `https://your-backend-url.onrender.com`

### Next Steps:
1. ✅ Test all endpoints
2. ✅ Verify data ingestion works
3. ✅ Test pair generation
4. ✅ Generate a sample deal brief
5. ✅ Share your deployed app!

---

## 💡 Pro Tips

1. **Monitor Build Logs** during first deployment
2. **Check Service Logs** if anything seems off
3. **Use Render Shell** for debugging database issues
4. **Enable Manual Deploy** to control when updates go live
5. **Set Up Alerts** for service failures (in Render dashboard)

---

## 🆘 Need Help?

If you encounter issues:
1. Check Render service logs
2. Verify all environment variables are set
3. Ensure database is running
4. Test endpoints individually
5. Review this guide's troubleshooting section

Good luck with your deployment! 🚀

