@echo off
cd /d "%~dp0"
call omp --model openai-codex/gpt-6.2-astra --thinking medium %*
exit /b %ERRORLEVEL%
