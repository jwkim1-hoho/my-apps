@echo off
chcp 65001 >nul
cd /d "%~dp0"
title 말로코딩 - 이 창을 닫지 마세요

where claude >nul 2>nul
if errorlevel 1 (
  echo [!] Claude Code가 설치되어 있지 않습니다. 안내문 1단계를 먼저 해 주세요.
  pause
  exit /b
)

where gh >nul 2>nul
if errorlevel 1 (
  echo [!] GitHub CLI가 없습니다. 아래 명령으로 설치한 뒤 다시 실행하세요.
  echo     winget install GitHub.cli
  pause
  exit /b
)

gh auth status >nul 2>nul
if errorlevel 1 (
  echo [i] GitHub 로그인이 필요합니다. 안내에 따라 로그인하세요.
  gh auth login --web --git-protocol https
)

echo.
echo  ==========================================================
echo   말로코딩 준비 완료
echo   휴대폰 Claude 앱 ^> Code 에서 "말로코딩" 세션을 여세요.
echo   마이크를 누르고 만들고 싶은 앱을 말하면 됩니다.
echo   * 이 창을 닫거나 PC를 절전시키면 연결이 끊깁니다.
echo  ==========================================================
echo.

claude remote-control --name "말로코딩 %USERNAME%"
pause
