# GitHub Pages Setup Guide
## Kitchener-Waterloo Wizards Basketball Association

---

## ✅ Pre-Deployment Checklist - ALL COMPLETE

### 1. File Structure ✅
- [x] `index.html` in root directory
- [x] All HTML files use relative paths
- [x] CSS files in `/css/` directory
- [x] JS files in `/js/` directory
- [x] Images in `/images/` directory
- [x] CNAME file in root with domain: `kw-wizards.ca`
- [x] robots.txt in root
- [x] sitemap.xml in root

### 2. URL Configuration ✅
- [x] CNAME contains: `kw-wizards.ca`
- [x] All meta tags updated to: `https://kw-wizards.ca`
- [x] All canonical links updated
- [x] All Open Graph URLs updated
- [x] No absolute paths to GitHub URLs

### 3. Path Configuration ✅
- [x] CSS: `href="css/mobile-fixes.css"` ✅
- [x] JS: `src="js/mobile-fixes.js"` ✅
- [x] Images: `src="images/logo.png"` ✅
- [x] Links: `href="about.html"` ✅
- [x] No leading slashes (/) in paths

### 4. Mobile & Desktop Ready ✅
- [x] Responsive design working
- [x] Mobile touch interactions fixed
- [x] Desktop navigation optimized
- [x] All pages tested

---

## 🚀 Deployment Steps

### Step 1: Create GitHub Repository (if not exists)

1. Go to https://github.com/new
2. Repository name: `Kitchener-Waterloo-Wizards-Basketball-Association`
3. Keep it **Public** (required for free GitHub Pages)
4. **Do NOT** initialize with README
5. Click "Create repository"

### Step 2: Connect Local Repository to GitHub

```bash
# Add the remote (replace YOUR-USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR-USERNAME/Kitchener-Waterloo-Wizards-Basketball-Association.git

# Verify remote was added
git remote -v
```

### Step 3: Commit All Changes

```bash
# Check what needs to be committed
git status

# Stage all changes
git add .

# Commit with message
git commit -m "Fix domain URLs and organize files for GitHub Pages"

# Verify commit
git log --oneline -1
```

### Step 4: Push to GitHub

```bash
# Push to main branch
git push -u origin main
```

If prompted for credentials:
- Username: Your GitHub username
- Password: Use a Personal Access Token (not your password)

**To create a Personal Access Token:**
1. Go to https://github.com/settings/tokens
2. Click "Generate new token (classic)"
3. Give it a name: "Website Deployment"
4. Select scope: `repo` (full control)
5. Click "Generate token"
6. Copy the token and use it as your password

### Step 5: Enable GitHub Pages

1. Go to your repository on GitHub
2. Click **Settings** tab
3. Scroll down to **Pages** section (left sidebar)
4. Under "Source", select:
   - Branch: `main`
   - Folder: `/ (root)`
5. Click **Save**

GitHub will show: "Your site is ready to be published at `https://YOUR-USERNAME.github.io/REPO-NAME/`"

### Step 6: Configure Custom Domain

1. In the same GitHub Pages settings
2. Under "Custom domain", enter: `kw-wizards.ca`
3. Click **Save**
4. Check "Enforce HTTPS" (may take a few minutes to become available)

### Step 7: Configure DNS (at your domain registrar)

You need to add DNS records at wherever you registered `kw-wizards.ca`:

**Option A: Using CNAME (Recommended)**
```
Type: CNAME
Name: www
Value: YOUR-USERNAME.github.io
```
```
Type: CNAME  
Name: @
Value: YOUR-USERNAME.github.io
```

**Option B: Using A Records**
```
Type: A
Name: @
Value: 185.199.108.153

Type: A
Name: @
Value: 185.199.109.153

Type: A
Name: @
Value: 185.199.110.153

Type: A
Name: @
Value: 185.199.111.153
```

**Note:** DNS changes can take 24-48 hours to propagate fully.

---

## 🔍 Verification Steps

### 1. Check GitHub Repository
```bash
# Visit: https://github.com/YOUR-USERNAME/Kitchener-Waterloo-Wizards-Basketball-Association
# Verify all files are present
```

### 2. Check GitHub Pages Deployment
1. Go to repository Settings → Pages
2. Should show: "Your site is live at https://kw-wizards.ca"
3. May take 5-10 minutes for first deployment

### 3. Test the Website
- Visit: `https://kw-wizards.ca`
- Test all navigation links
- Test on mobile device
- Verify images load
- Check console for errors (F12)

---

## 🐛 Troubleshooting 404 Errors

### Issue: 404 - Site not found

**Possible causes:**

1. **Files not pushed to GitHub**
   ```bash
   git status
   git push origin main
   ```

2. **Wrong branch selected in GitHub Pages settings**
   - Go to Settings → Pages
   - Ensure Branch is set to `main` and folder is `/ (root)`

3. **DNS not configured or not propagated yet**
   - Check DNS: https://dnschecker.org/#CNAME/kw-wizards.ca
   - Wait 24-48 hours for full propagation
   - In the meantime, use: `https://YOUR-USERNAME.github.io/REPO-NAME/`

4. **Custom domain not working**
   - Temporarily remove custom domain in Settings → Pages
   - Test with GitHub URL: `https://YOUR-USERNAME.github.io/REPO-NAME/`
   - If that works, re-add custom domain

5. **CNAME file missing or incorrect**
   ```bash
   cat CNAME
   # Should show: kw-wizards.ca
   ```

### Issue: CSS/JS not loading

**Check:**
```bash
# Verify paths are relative, not absolute
grep 'href="css/' index.html
grep 'src="js/' index.html

# Should NOT see:
# href="/css/" or src="/js/"
```

### Issue: Images not loading

**Check:**
```bash
# Verify image paths
grep 'src="images/' index.html

# Ensure images exist
ls images/
```

---

## 📊 Current Configuration

### Domain
```
kw-wizards.ca
```

### File Paths (All Relative)
```
CSS:    css/mobile-fixes.css ✅
JS:     js/mobile-fixes.js ✅
Images: images/wizard-logo.png ✅
Links:  about.html ✅
```

### All Meta Tags Updated
```
Open Graph: https://kw-wizards.ca ✅
Twitter:    https://kw-wizards.ca ✅
Canonical:  https://kw-wizards.ca ✅
Schema:     https://kw-wizards.ca ✅
```

---

## 🎯 Expected Timeline

1. **Push to GitHub:** Immediate
2. **First build:** 5-10 minutes
3. **GitHub.io URL live:** 10-15 minutes
4. **Custom domain (if DNS ready):** 15-30 minutes
5. **Full DNS propagation:** 24-48 hours
6. **HTTPS certificate:** 30 minutes - 24 hours

---

## 📞 Quick Commands Reference

```bash
# Check git status
git status

# Stage and commit all changes
git add .
git commit -m "Deploy to GitHub Pages"

# Push to GitHub
git push origin main

# View remote repository
git remote -v

# Check current branch
git branch
```

---

## ✅ Final Checklist Before Push

- [x] CNAME file has correct domain: `kw-wizards.ca`
- [x] All URLs in HTML updated to `kw-wizards.ca`
- [x] All paths are relative (no leading /)
- [x] CSS files in `/css/` directory
- [x] JS files in `/js/` directory
- [x] Images in `/images/` directory
- [x] index.html in root directory
- [x] All changes committed locally

**Status: READY TO PUSH! ✅**

---

## 📝 After Deployment

Once live, test:
1. Homepage loads: `https://kw-wizards.ca`
2. All navigation works
3. Mobile menu functions
4. Registration form accessible
5. Images display properly
6. No console errors
7. SSL/HTTPS working

---

**Need Help?**
- GitHub Pages Docs: https://docs.github.com/pages
- DNS Help: Contact your domain registrar
- Website Issues: Check browser console (F12)

---

*Last Updated: 2025-11-01*
*Status: Ready for Deployment ✅*
