#!/bin/bash
# ============================================================
# Sri Chaitanya School — GitHub Setup & Push Script
# Usage: bash setup-and-push.sh YOUR_GITHUB_USERNAME REPO_NAME
# ============================================================

set -e

GITHUB_USERNAME="${1}"
REPO_NAME="${2:-sri-chaitanya-school}"

if [ -z "$GITHUB_USERNAME" ]; then
  echo "❌  Please provide your GitHub username."
  echo "    Usage: bash setup-and-push.sh YOUR_GITHUB_USERNAME REPO_NAME"
  exit 1
fi

REMOTE_URL="https://github.com/${GITHUB_USERNAME}/${REPO_NAME}.git"

echo ""
echo "=================================================="
echo "  Sri Chaitanya Group of Schools — Deploy Script"
echo "=================================================="
echo ""
echo "👤  GitHub User : $GITHUB_USERNAME"
echo "📦  Repo Name   : $REPO_NAME"
echo "🔗  Remote URL  : $REMOTE_URL"
echo ""

# Init git if not already initialised
if [ ! -d ".git" ]; then
  echo "⚙️   Initialising git repository..."
  git init
  git branch -M main
fi

# Set or update remote
if git remote get-url origin &>/dev/null; then
  echo "🔄  Updating remote origin..."
  git remote set-url origin "$REMOTE_URL"
else
  echo "🔗  Adding remote origin..."
  git remote add origin "$REMOTE_URL"
fi

# Stage all files
echo "📂  Staging all files..."
git add .

# Commit
echo "💾  Creating commit..."
git commit -m "🚀 Initial deploy: Sri Chaitanya School website" --allow-empty

# Push
echo "⬆️   Pushing to GitHub (branch: main)..."
git push -u origin main

echo ""
echo "✅  Done! Your code is on GitHub."
echo ""
echo "👉  Next step — enable GitHub Pages:"
echo "    1. Go to: https://github.com/${GITHUB_USERNAME}/${REPO_NAME}/settings/pages"
echo "    2. Under 'Source', select:  GitHub Actions"
echo "    3. Wait ~60 seconds for the workflow to run"
echo "    4. Your site will be live at:"
echo "       https://${GITHUB_USERNAME}.github.io/${REPO_NAME}/"
echo ""
