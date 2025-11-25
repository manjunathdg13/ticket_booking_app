@echo off
REM Helper script to initialize git repo (if needed) and push to GitHub.
REM Usage: push-to-github.bat <remote-repo-url>

setlocal

n:: Check for git installation
ngit --version >nul 2>&1
if errorlevel 1 (
  echo Git is not installed or not on PATH. Install Git and re-run this script.
  exit /b 1
)

n:: Initialize repo if .git missing
if not exist .git (
  echo Initializing git repository...
  git init || exit /b 1
  git config user.name "GitHub Copilot"
  git config user.email "copilot@example.com"
  git add . || exit /b 1
  git commit -m "Initial commit" || echo No changes to commit.
  git branch -M main || exit /b 1
) else (
  echo Repository already initialized. Staging changes...
  git add . || exit /b 1
  git commit -m "Update" || echo No changes to commit.
)

nif "%1"=="" (
  echo.
  echo ERROR: Missing remote repository URL.
  echo Usage: push-to-github.bat https://github.com/username/repo.git
  exit /b 1
)

nset REMOTE_URL=%1

n:: Replace origin if exists
ngit remote remove origin 2>nul || echo Removing old origin if present...
git remote add origin %REMOTE_URL% || exit /b 1
ngit push -u origin main || (
  echo Failed to push. If the remote requires authentication, run the commands manually or set up credential helper.
  exit /b 1
)

echo Push successful.
endlocal

