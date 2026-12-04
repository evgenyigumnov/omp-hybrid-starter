# OMP project workflow

For engineer.bat, scientist.bat, and student.bat, the main OMP session may act as an orchestrator and assign repository work to the project worker, which uses the local Strata Qwen model. Give it focused assignments and review its changes. The worker must not spawn child agents.

When started with worker.bat, the main OMP session is already running the local Qwen model. Do the requested repository work directly in that session. Do not delegate or spawn subagents; worker.bat omits the task tool.
