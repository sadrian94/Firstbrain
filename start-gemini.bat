@echo off
chcp 65001 >nul 2>&1
title Firstbrain - AI-Native Second Brain (Gemini)

:: Navigate to vault root
cd /d "%~dp0"

echo.
echo   +-------------------------------------+
echo   ^|         Firstbrain v3.0              ^|
echo   ^|    AI-Native Second Brain            ^|
echo   ^|          (Gemini CLI)                ^|
echo   +-------------------------------------+
echo.

:: -- Step 1: Check Node.js --------------------------------
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo   [ERROR] Node.js is not installed.
    echo   Install it from: https://nodejs.org ^(^>= v22^)
    echo.
    pause
    exit /b 1
)

echo   [OK] Node.js detected

:: -- Step 2: Check Gemini CLI -------------------------
where gemini >nul 2>&1
if %errorlevel% neq 0 (
    echo   [ERROR] Gemini CLI is not installed.
    echo.
    echo   Install it with:
    echo     npm install -g @anthropic-ai/gemini-cli
    echo.
    echo   More info: https://github.com/anthropics/gemini-cli
    echo.
    pause
    exit /b 1
) else (
    echo   [OK] Gemini CLI detected
)

:: -- Step 3: Check vault structure -------------------------
set VAULT_OK=1
if not exist "GEMINI.md" (
    echo   [ERROR] Missing GEMINI.md
    set VAULT_OK=0
)
if not exist "00 - Inbox" (
    echo   [ERROR] Missing folder: 00 - Inbox
    set VAULT_OK=0
)
if not exist "05 - Templates" (
    echo   [ERROR] Missing folder: 05 - Templates
    set VAULT_OK=0
)

if %VAULT_OK%==1 (
    echo   [OK] Vault structure intact
) else (
    echo   [ERROR] Vault structure incomplete. Please re-clone the repository.
    pause
    exit /b 1
)

:: -- Step 4: Check optional semantic search ----------------
if exist "node_modules\@huggingface" (
    echo   [OK] Semantic search ^(Transformers.js^)
) else (
    echo   [--] Semantic search not installed ^(optional^)
    echo        Run: npm install
)

:: -- Step 5: Launch ----------------------------------------
echo.
echo   Starting Gemini CLI...
echo   Vault: %cd%
echo.
echo   Quick commands:
echo     /scan       Build vault indexes
echo     /briefing   Daily summary
echo     /create     Create a note
echo     /daily      Today's daily note
echo     /process    Execute inbox prompts
echo.
echo   -------------------------------------
echo.

:: Start Gemini CLI
gemini
