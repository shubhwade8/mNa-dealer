@echo off
REM M&A Analyzer - GitHub Push Script (Windows)
echo.
echo 🚀 M&A Analyzer - GitHub Push Helper
echo ====================================
echo.

REM Check if git is installed
git --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Git is not installed!
    echo 📥 Download from: https://git-scm.com/download/win
    pause
    exit /b 1
)

echo ✅ Git is installed
echo.

REM Initialize git if needed
if not exist .git (
    echo 📁 Initializing git repository...
    git init
    echo ✅ Git repository initialized
) else (
    echo ✅ Git repository already exists
)

REM Add all files
echo.
echo 📦 Adding all files...
git add .
echo ✅ Files staged
echo.

REM Create commit
echo 📝 Creating commit...
git commit -m "M&A Analyzer - Ready for Render deployment"
echo ✅ Commit created
echo.

REM Check for remote
git remote | findstr /C:"origin" >nul 2>&1
if errorlevel 1 (
    echo 📋 You need to add your GitHub repository URL
    echo    Example: https://github.com/YOUR_USERNAME/YOUR_REPO.git
    echo.
    set /p repo_url="Enter your GitHub repository URL: "
    
    if "%repo_url%"=="" (
        echo ❌ No URL provided. Exiting.
        pause
        exit /b 1
    )
    
    git remote add origin "%repo_url%"
    echo ✅ Remote added
) else (
    echo 🔗 Using existing remote
)

REM Set branch to main
git branch -M main

REM Push to GitHub
echo.
echo ⬆️  Pushing to GitHub...
echo    ^(You may be asked for GitHub credentials^)
echo.

git push -u origin main
if errorlevel 1 (
    echo.
    echo ❌ Push failed!
    echo.
    echo 💡 Common issues:
    echo    - Authentication: Use Personal Access Token as password
    echo    - Repository doesn't exist: Create it on GitHub first
    echo    - Permission denied: Check repository access
    echo.
    echo 📖 See GITHUB_PUSH_INSTRUCTIONS.md for help
) else (
    echo.
    echo ✅ SUCCESS! Code pushed to GitHub
    echo.
    echo 📋 Next steps:
    echo    1. Go to https://dashboard.render.com
    echo    2. Follow RENDER_DEPLOYMENT_STEPS.md
    echo    3. Connect your GitHub repo to Render
)

pause

