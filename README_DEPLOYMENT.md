# 🚀 Quick Start: Push to GitHub & Deploy

## Option 1: Easy Way (Windows)

1. **Double-click:** `push-to-github.bat`
2. **Enter your GitHub repo URL** when prompted
3. **Done!** Then follow deployment steps below

## Option 2: Easy Way (Mac/Linux)

1. **Open terminal** in this folder
2. **Run:** `chmod +x push-to-github.sh && ./push-to-github.sh`
3. **Enter your GitHub repo URL** when prompted
4. **Done!** Then follow deployment steps below

## Option 3: Manual (Any OS)

See **GITHUB_PUSH_INSTRUCTIONS.md** for detailed steps.

---

## 📤 Step 1: Push to GitHub

### First, create a GitHub repository:

1. Go to https://github.com/new
2. Name it (e.g., `ma-analyzer`)
3. **Don't** initialize with README
4. Click "Create repository"
5. **Copy the repository URL**

### Then push your code:

**Windows:** Double-click `push-to-github.bat`

**Mac/Linux:** Run `./push-to-github.sh`

**Manual:** See `GITHUB_PUSH_INSTRUCTIONS.md`

---

## 🚀 Step 2: Deploy on Render (Separate Services)

Since blueprints don't always work, deploy each service separately:

### Quick Steps:

1. **PostgreSQL Database:**
   - New → PostgreSQL
   - Name: `ma-deals-postgres`
   - Copy Internal Database URL

2. **Redis:**
   - New → Redis  
   - Name: `ma-deals-redis`
   - Copy Redis URL

3. **Backend Service:**
   - New → Web Service
   - Connect GitHub repo
   - Build: `pip install --upgrade pip && pip install -r backend/requirements.txt`
   - Start: `python -m uvicorn backend.api.main:app --host 0.0.0.0 --port $PORT`
   - Add env vars: `DATABASE_URL`, `REDIS_URL`, `PYTHONUNBUFFERED=1`

4. **Frontend Service:**
   - New → Web Service
   - Root Directory: `frontend`
   - Build: `npm install && npm run build && npm install -g serve`
   - Start: `serve -s dist -l $PORT`
   - Add env var: `VITE_API_BASE_URL` = your backend URL

**📖 Full details:** See `RENDER_DEPLOYMENT_STEPS.md`

---

## ✅ Checklist

- [ ] Code pushed to GitHub
- [ ] PostgreSQL created
- [ ] Redis created
- [ ] Backend deployed and running
- [ ] Frontend deployed and running
- [ ] Test `/health` endpoint works
- [ ] Test data ingestion works

---

## 📚 Detailed Guides

- **GitHub Push:** `GITHUB_PUSH_INSTRUCTIONS.md`
- **Render Deployment:** `RENDER_DEPLOYMENT_STEPS.md`
- **Troubleshooting:** Check logs in Render dashboard

---

**Need help?** All instructions are in the markdown files above! 📖

