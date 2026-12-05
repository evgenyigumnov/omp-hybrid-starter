@echo off
cd /d "%~dp0"
call omp --model openai-codex/gpt-6-luna --thinking max %*
exit /b %ERRORLEVEL%
