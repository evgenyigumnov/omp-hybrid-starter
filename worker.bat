@echo off
cd /d "%~dp0"
call omp --model strata130k/qwen4-35b-a3b-130k --thinking max --tools=read,edit,write,bash,grep,glob,lsp,ast_edit %*
exit /b %ERRORLEVEL%
