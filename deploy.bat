@echo off
chcp 65001 >nul
echo ======================================
echo   Tea Culture Map - GitHub Deploy
echo ======================================
echo.

set /p GITHUB_USER=Enter GitHub username: 
set /p GITHUB_TOKEN=Enter GitHub Token (ghp_xxx): 
set REPO_NAME=tea-culture-map

echo.
echo Starting deployment...
echo.

cd /d "%~dp0"

if exist ".git" rmdir /s /q ".git"

git init
git config user.name "OpenClaw"
git config user.email "openclaw@local"

git add .
git commit -m "Tea culture map v1.0"

git remote add origin https://%GITHUB_TOKEN%@github.com/%GITHUB_USER%/%REPO_NAME%.git

git branch -M main

git push -u origin main --force

echo.
echo ======================================
echo   Deployment Complete!
echo ======================================
echo.
echo Repository URL:
echo https://github.com/%GITHUB_USER%/%REPO_NAME%
echo.
echo Pages URL (wait 1-2 min):
echo https://%GITHUB_USER%.github.io/%REPO_NAME%/
echo.
echo Next Steps:
echo 1. Go to: https://github.com/%GITHUB_USER%/%REPO_NAME%/settings/pages
echo 2. Source: select "main branch" - Save
echo 3. Wait 1-2 minutes
echo 4. Share the Pages URL with your friend!
echo.
pause
