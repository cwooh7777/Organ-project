@echo off
chcp 65001 >nul
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo [오류] Node.js 18 이상이 필요합니다.
  echo 다운로드: https://nodejs.org/
  pause
  exit /b 1
)
echo 인체 4대 기관계 AI 학습 서버(Gemini 4 Hydrogen v2)를 시작합니다...
node server.js
pause
