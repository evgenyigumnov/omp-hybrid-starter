@echo off
cd /d "%~dp0"
call omp --model strata130k/qwen4-35b-a3b-130k --thinking max %*
exit /b %ERRORLEVEL%
