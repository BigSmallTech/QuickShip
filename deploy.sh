#!/bin/bash

# QuickShip GitHub Deployment Script
# Run this to push your code to GitHub

echo "🚀 QuickShip Deployment Script"
echo "================================"
echo ""

# Configure git user (update these with your info)
echo "📝 Configuring Git..."
git config user.name "BigSmallTech"
git config user.email "bigsmallconsulting@gmail.com"

# Set default branch to main
echo "🌿 Setting default branch to main..."
git branch -M main

# Add remote repository
echo "🔗 Adding remote repository..."
git remote remove origin 2>/dev/null
git remote add origin https://github.com/BigSmallTech/QuickShip.git

# Stage all files
echo "📦 Staging files..."
git add .

# Commit
echo "💾 Committing changes..."
git commit -m "Initial commit - QuickShip MVP launch

- Customer quote form with international address support
- Real-time quote comparison (price vs speed)
- Admin dashboard for tracking quotes
- Mobile responsive design
- Ready for deployment to Netlify/Vercel"

# Push to GitHub
echo "🚀 Pushing to GitHub..."
git push -u origin main

echo ""
echo "✅ Successfully pushed to GitHub!"
echo ""
echo "📋 Next Steps:"
echo "1. Go to https://github.com/BigSmallTech/QuickShip"
echo "2. Verify your files are there"
echo "3. Deploy to Netlify or Vercel (see docs/DEPLOYMENT.md)"
echo ""
echo "🌐 Deployment Options:"
echo "   • Netlify: https://netlify.com (recommended)"
echo "   • Vercel: https://vercel.com"
echo "   • GitHub Pages: Settings → Pages in your repo"
echo ""
