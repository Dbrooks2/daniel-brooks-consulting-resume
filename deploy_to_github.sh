#!/bin/bash

echo "============================================"
echo "Deploying Daniel Brooks Consulting Resume to GitHub"
echo "============================================"
echo ""

# Check if GitHub CLI is installed
if ! command -v gh &> /dev/null; then
    echo "ERROR: GitHub CLI (gh) is not installed."
    echo "Please install GitHub CLI from: https://cli.github.com/"
    echo "Then run this script again."
    exit 1
fi

# Authenticate with GitHub if needed
echo "Checking GitHub authentication..."
if ! gh auth status &> /dev/null; then
    echo "You need to authenticate with GitHub first."
    echo "Running: gh auth login"
    gh auth login
fi

# Get GitHub username
GITHUB_USER=$(gh api user --jq .login)
echo "GitHub user: $GITHUB_USER"

# Create GitHub repository
echo ""
echo "Creating GitHub repository: daniel-brooks-consulting-resume"
gh repo create daniel-brooks-consulting-resume --public --description "Consulting-optimized resume for Daniel Brooks - AI Engineer transitioning to Management Consulting"

# Add remote origin
echo ""
echo "Adding GitHub remote..."
git remote add origin "https://github.com/$GITHUB_USER/daniel-brooks-consulting-resume.git"

# Push to GitHub
echo ""
echo "Pushing to GitHub..."
git branch -M main
git push -u origin main

echo ""
echo "============================================"
echo "SUCCESS! Your resume repository is now on GitHub!"
echo "Repository URL: https://github.com/$GITHUB_USER/daniel-brooks-consulting-resume"
echo "============================================"
echo ""

# Ask to open repository in browser
read -p "Open repository in browser? (y/n): " OPEN_BROWSER
if [[ $OPEN_BROWSER == "y" || $OPEN_BROWSER == "Y" ]]; then
    if command -v xdg-open &> /dev/null; then
        xdg-open "https://github.com/$GITHUB_USER/daniel-brooks-consulting-resume"
    elif command -v open &> /dev/null; then
        open "https://github.com/$GITHUB_USER/daniel-brooks-consulting-resume"
    else
        echo "Please manually open: https://github.com/$GITHUB_USER/daniel-brooks-consulting-resume"
    fi
fi