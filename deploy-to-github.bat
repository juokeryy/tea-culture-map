@echo off
chcp 65001 >nul
echo ======================================
echo   茶文化地图 - GitHub Pages 部署脚本
echo ======================================
echo.
echo 请输入你的 GitHub 信息：
echo.

set /p GITHUB_USER=GitHub 用户名：
set /p GITHUB_TOKEN=GitHub Token (ghp_xxx)：
set REPO_NAME=tea-culture-map

echo.
echo 开始部署...
echo.

cd /d "%~dp0"

:: 删除旧的 .git 文件夹（如果有）
if exist ".git" rmdir /s /q ".git"

:: 初始化 Git
git init
git config user.name "OpenClaw"
git config user.email "openclaw@local"

:: 添加所有文件
git add .
git commit -m "茶文化国际交往地图 v1.0"

:: 添加远程仓库
git remote add origin https://%GITHUB_TOKEN%@github.com/%GITHUB_USER%/%REPO_NAME%.git

:: 推送到 GitHub
git push -u origin main --force

echo.
echo ======================================
echo   部署完成！
echo ======================================
echo.
echo GitHub 仓库地址：
echo https://github.com/%GITHUB_USER%/%REPO_NAME%
echo.
echo Pages 网址（等 1-2 分钟后访问）：
echo https://%GITHUB_USER%.github.io/%REPO_NAME%/
echo.
echo 下一步：
echo 1. 访问仓库：https://github.com/%GITHUB_USER%/%REPO_NAME%
echo 2. Settings -> Pages -> Source 选 "main branch" -> Save
echo 3. 等 1-2 分钟，Pages 网址即可访问
echo 4. 把网址发给朋友！
echo.
pause
