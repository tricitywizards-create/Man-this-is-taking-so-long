#!/bin/bash

echo "=========================================="
echo "GitHub Pages Deployment Script"
echo "=========================================="
echo ""

# Step 1: Check if files are ready
echo "Step 1: Checking files..."
if [ ! -f "index.html" ]; then
    echo "❌ ERROR: index.html not found!"
    exit 1
fi

if [ ! -f "CNAME" ]; then
    echo "❌ ERROR: CNAME not found!"
    exit 1
fi

echo "✅ Required files present"
echo ""

# Step 2: Commit all changes
echo "Step 2: Committing changes..."
git add .
git commit -m "Prepare site for GitHub Pages deployment" || echo "No changes to commit"
echo ""

# Step 3: Check for remote
echo "Step 3: Checking GitHub remote..."
REMOTE=$(git remote -v | grep origin)

if [ -z "$REMOTE" ]; then
    echo "❌ No GitHub remote found!"
    echo ""
    echo "You need to add your GitHub repository as a remote."
    echo ""
    echo "Run this command (replace YOUR-USERNAME and REPO-NAME):"
    echo "  git remote add origin https://github.com/YOUR-USERNAME/REPO-NAME.git"
    echo ""
    echo "Then run this script again."
    exit 1
else
    echo "✅ Remote configured:"
    echo "$REMOTE"
fi
echo ""

# Step 4: Push to GitHub
echo "Step 4: Pushing to GitHub..."
echo "Running: git push -u origin main"
echo ""

git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "=========================================="
    echo "✅ SUCCESS! Files pushed to GitHub"
    echo "=========================================="
    echo ""
    echo "Next steps:"
    echo "1. Go to your repository on GitHub"
    echo "2. Click Settings → Pages"
    echo "3. Set Source to: main branch, / (root)"
    echo "4. Add custom domain: kw-wizards.ca"
    echo "5. Wait 2-5 minutes for deployment"
    echo ""
else
    echo ""
    echo "❌ Push failed. Check your credentials or remote URL."
    exit 1
fi
