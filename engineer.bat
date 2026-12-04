@echo off
cd /d "%~dp0"
call omp --model openai-codex/gpt-6.1-terra --thinking medium %*
exit /b %ERRORLEVEL%
