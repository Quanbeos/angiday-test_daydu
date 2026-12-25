@echo off
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo Can cai Node.js 22.14 tro len de chay ANGIDAY.
  pause
  exit /b 1
)
node server/main.mjs
if errorlevel 1 pause
