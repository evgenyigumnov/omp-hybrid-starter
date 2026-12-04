@echo off
cd /d "%~dp0"
call omp --model strata130k/qwen4-35b-a3b-130k --thinking max --tools=read,edit,write,bash,grep,glob,find,lsp,ast_edit --append-system-prompt "This is worker.bat. Work directly in the main session with the local Qwen model. Do not delegate tasks or spawn subagents." %*
exit /b %ERRORLEVEL%
