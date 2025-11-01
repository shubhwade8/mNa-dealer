# 📤 How to Push to GitHub

## Method 1: Using GitHub Desktop (Easiest)

1. **Download GitHub Desktop:** https://desktop.github.com
2. **Install and sign in** with your GitHub account
3. **Clone or Add Repository:**
   - Click "File" → "Add Local Repository"
   - Navigate to your `MandA_analyzer-main` folder
   - Click "Add Repository"
4. **Commit and Push:**
   - Write commit message: "Ready for Render deployment"
   - Click "Commit to main"
   - Click "Publish repository" (first time) or "Push origin" (subsequent)

---

## Method 2: Using Command Line (Git)

### If you don't have Git installed:
- **Windows:** Download from https://git-scm.com/download/win
- **Mac:** `brew install git` or download from git-scm.com
- **Linux:** `sudo apt install git`

### Step-by-Step Commands:

```bash
# 1. Navigate to your project folder
cd MandA_analyzer-main

# 2. Initialize git (if not already done)
git init

# 3. Add all files
git add .

# 4. Create first commit
git commit -m "M&A Analyzer - Ready for Render deployment"

# 5. Create a new repository on GitHub:
#    - Go to https://github.com/new
#    - Name it (e.g., "ma-analyzer")
#    - Don't initialize with README
#    - Click "Create repository"

# 6. Copy the repository URL (shown after creation)
#    Example: https://github.com/YOUR_USERNAME/ma-analyzer.git

# 7. Add GitHub remote (replace with YOUR repo URL)
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git

# 8. Rename branch to main (if needed)
git branch -M main

# 9. Push to GitHub
git push -u origin main
```

### If you get authentication errors:

**Option A: Use GitHub Personal Access Token**
1. Go to GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Generate new token
3. Use token as password when pushing

**Option B: Use SSH (More secure)**
```bash
# Generate SSH key
ssh-keygen -t ed25519 -C "your_email@example.com"

# Add to GitHub: Settings → SSH and GPG keys → New SSH key
# Copy public key from: ~/.ssh/id_ed25519.pub

# Use SSH URL instead:
git remote set-url origin git@github.com:YOUR_USERNAME/YOUR_REPO_NAME.git
```

---

## Method 3: Using VS Code

1. **Open VS Code** in your project folder
2. **Install Git extension** (if needed)
3. **Source Control Panel:**
   - Click Source Control icon (left sidebar)
   - Click "Initialize Repository"
   - Stage all files (click +)
   - Write commit message
   - Click ✓ to commit
4. **Push to GitHub:**
   - Click "..." menu → "Publish to GitHub"
   - Or: Click "..." → "Push" (if repo exists)

---

## Quick Check: Is it pushed?

Visit: `https://github.com/YOUR_USERNAME/YOUR_REPO_NAME`

You should see all your files including:
- ✅ `backend/` folder
- ✅ `frontend/` folder
- ✅ `render.yaml`
- ✅ `README.md`

---

## 🆘 Common Issues

### "Repository not found"
- Check repository name is correct
- Verify you have access to the repository

### "Authentication failed"
- Use Personal Access Token instead of password
- Or set up SSH keys

### "Nothing to commit"
- Files might be ignored by `.gitignore`
- Check if files are actually staged: `git status`

### "Remote already exists"
```bash
# Remove existing remote
git remote remove origin

# Add correct remote
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
```

---

## ✅ After Pushing

Once code is on GitHub:
1. ✅ Copy your repository URL
2. ✅ Go to Render dashboard
3. ✅ Follow separate deployment steps
4. ✅ Connect GitHub repo to Render services

---

**Need help?** Check GitHub's official guide: https://docs.github.com/en/get-started

