# ⚡ Quick Deploy Checklist

## Before You Start (5 minutes)

- [ ] **Push code to GitHub**
  ```bash
  git add .
  git commit -m "Ready for Render"
  git push
  ```

- [ ] **Verify render.yaml exists** in root directory ✅

- [ ] **Create Render account** at https://render.com

---

## Deploy Steps (10 minutes)

### 1. Create Blueprint
- Go to https://dashboard.render.com
- Click **"New +"** → **"Blueprint"**
- Connect your GitHub repository
- Render auto-detects `render.yaml`
- Click **"Apply"**

### 2. Wait for Build
- ⏱️ First deployment: ~5-10 minutes
- Watch build logs in each service
- ✅ Green = Success, ❌ Red = Check logs

### 3. Get Your URLs
- Backend URL: `https://your-backend-name.onrender.com`
- Frontend URL: `https://your-frontend-name.onrender.com`

### 4. Update Frontend API URL
- Go to Frontend service → **"Environment"** tab
- Set `VITE_API_BASE_URL` = your backend URL
- Save (service restarts automatically)

---

## Test It Works (2 minutes)

```bash
# 1. Health check
curl https://your-backend.onrender.com/health
# Should return: {"status": "ok"}

# 2. Ingest data
curl -X POST "https://your-backend.onrender.com/ingest?limit=10&mock=true"

# 3. Get pairs
curl "https://your-backend.onrender.com/pairs?acquirer=AAPL&top=5"
```

---

## Common Issues & Fixes

| Problem | Quick Fix |
|---------|-----------|
| Backend won't start | Check logs, verify PostgreSQL is running |
| Frontend can't connect | Update `VITE_API_BASE_URL` in frontend env vars |
| Database errors | Verify `DATABASE_URL` is set automatically |
| Service sleeping | Free tier sleeps after 15min; first request wakes it |

---

## Your URLs Template

Update these in your documentation:

```
Backend API: https://[your-backend-name].onrender.com
Frontend:    https://[your-frontend-name].onrender.com
Health:      https://[your-backend-name].onrender.com/health
```

---

## ✅ Success Criteria

- [ ] Backend health endpoint returns `{"status": "ok"}`
- [ ] Frontend loads without errors
- [ ] Can ingest companies
- [ ] Can generate pairs
- [ ] Can create deal briefs

---

**Full guide:** See `DEPLOYMENT_GUIDE.md` for detailed instructions.

