@echo off
echo ============================================
echo Deploying Daniel Brooks Consulting Resume to GitHub
echo ============================================
echo.

:: Check if GitHub CLI is installed
gh --version >nul 2>&1
if %ERRORLEVEL% neq 0 (
    echo ERROR: GitHub CLI (gh) is not installed.
    echo Please install GitHub CLI from: https://cli.github.com/
    echo Then run this script again.
    pause
    exit /b 1
)

:: Authenticate with GitHub if needed
echo Checking GitHub authentication...
gh auth status >nul 2>&1
if %ERRORLEVEL% neq 0 (
    echo You need to authenticate with GitHub first.
    echo Running: gh auth login
    gh auth login
)

:: Create GitHub repository
echo.
echo Creating GitHub repository: daniel-brooks-consulting-resume
gh repo create daniel-brooks-consulting-resume --public --description "Consulting-optimized resume for Daniel Brooks - AI Engineer transitioning to Management Consulting"

:: Add remote origin
echo.
echo Adding GitHub remote...
git remote add origin https://github.com/%USERNAME%/daniel-brooks-consulting-resume.git

:: Push to GitHub
echo.
echo Pushing to GitHub...
git branch -M main
git push -u origin main

echo.
echo ============================================
echo SUCCESS! Your resume repository is now on GitHub!
echo Repository URL: https://github.com/%USERNAME%/daniel-brooks-consulting-resume
echo ============================================
echo.

:: Open repository in browser
set /p OPEN_BROWSER="Open repository in browser? (y/n): "
if /i "%OPEN_BROWSER%"=="y" (
    start "" "https://github.com/%USERNAME%/daniel-brooks-consulting-resume"
)

pause