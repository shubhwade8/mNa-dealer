#!/bin/bash

# M&A Analyzer - GitHub Push Script
# This script helps you push your code to GitHub

echo "🚀 M&A Analyzer - GitHub Push Helper"
echo "===================================="
echo ""

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed!"
    echo "📥 Download from: https://git-scm.com/downloads"
    exit 1
fi

echo "✅ Git is installed"
echo ""

# Initialize git if needed
if [ ! -d .git ]; then
    echo "📁 Initializing git repository..."
    git init
    echo "✅ Git repository initialized"
else
    echo "✅ Git repository already exists"
fi

# Add all files
echo ""
echo "📦 Adding all files..."
git add .
echo "✅ Files staged"

# Check if there are changes
if git diff --staged --quiet && git diff --quiet; then
    echo ""
    echo "⚠️  No changes to commit"
    echo "💡 Files might already be committed"
else
    # Create commit
    echo ""
    echo "📝 Creating commit..."
    git commit -m "M&A Analyzer - Ready for Render deployment"
    echo "✅ Commit created"
fi

# Check if remote exists
if git remote | grep -q origin; then
    REMOTE_URL=$(git remote get-url origin)
    echo ""
    echo "🔗 Existing remote: $REMOTE_URL"
    echo ""
    read -p "Do you want to use this remote? (y/n): " use_existing
    if [ "$use_existing" != "y" ]; then
        echo ""
        read -p "Enter your GitHub repository URL: " repo_url
        git remote set-url origin "$repo_url"
        echo "✅ Remote updated"
    fi
else
    echo ""
    echo "📋 You need to add your GitHub repository URL"
    echo "   Example: https://github.com/YOUR_USERNAME/YOUR_REPO.git"
    echo ""
    read -p "Enter your GitHub repository URL: " repo_url
    
    if [ -z "$repo_url" ]; then
        echo "❌ No URL provided. Exiting."
        exit 1
    fi
    
    git remote add origin "$repo_url"
    echo "✅ Remote added"
fi

# Set branch to main
git branch -M main

# Push to GitHub
echo ""
echo "⬆️  Pushing to GitHub..."
echo "   (You may be asked for GitHub credentials)"
echo ""

if git push -u origin main; then
    echo ""
    echo "✅ SUCCESS! Code pushed to GitHub"
    echo ""
    echo "📋 Next steps:"
    echo "   1. Go to https://dashboard.render.com"
    echo "   2. Follow RENDER_DEPLOYMENT_STEPS.md"
    echo "   3. Connect your GitHub repo to Render"
else
    echo ""
    echo "❌ Push failed!"
    echo ""
    echo "💡 Common issues:"
    echo "   - Authentication: Use Personal Access Token as password"
    echo "   - Repository doesn't exist: Create it on GitHub first"
    echo "   - Permission denied: Check repository access"
    echo ""
    echo "📖 See GITHUB_PUSH_INSTRUCTIONS.md for help"
fi

