@echo off
cd /d "%~dp0"
call omp --model openai-codex/gpt-6.2-sol --thinking medium %*
exit /b %ERRORLEVEL%
